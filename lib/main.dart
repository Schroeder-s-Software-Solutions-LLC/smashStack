import 'dart:async';

import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'auth/firebase_auth/firebase_user_provider.dart';
import 'auth/firebase_auth/auth_util.dart';

import 'backend/firebase/firebase_config.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'services/ad_service.dart';
import 'services/revenue_cat_service.dart';
import 'services/audio_service.dart';

void main() {
  // Everything runs inside a guarded zone so an error thrown during startup
  // or later in an async callback is reported, not left to take the app down.
  runZonedGuarded(_startApp, _reportZoneError);
}

Future<void> _startApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();

  final firebaseReady = await _safeInit('Firebase', initFirebase);
  if (firebaseReady && !kIsWeb) {
    _installCrashReporting();
  }

  await _safeInit('Theme', FlutterFlowTheme.initialize);

  final appState = FFAppState(); // Initialize FFAppState
  await _safeInit('App state', appState.initializePersistedState);

  if (!kIsWeb) {
    // Not awaited: the consent form waits on the user, and the app should
    // start behind it rather than block on it.
    unawaited(_safeInit('Ads', AdService().init));
    await _safeInit('Purchases', RevenueCatService().init);
  }
  await _safeInit('Audio', AudioService().init);

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => appState),
      ChangeNotifierProvider(create: (context) => RevenueCatService()),
    ],
    child: MyApp(),
  ));
}

/// Runs one startup step. A failure is logged and reported, and startup
/// carries on, so one broken service cannot leave the app stuck on the
/// splash screen or crash it on launch.
Future<bool> _safeInit(String name, Future<dynamic> Function() init) async {
  try {
    await init();
    return true;
  } catch (error, stack) {
    debugPrint('Startup step "$name" failed: $error');
    _recordNonFatal(error, stack, reason: 'startup: $name');
    return false;
  }
}

bool _crashReportingReady = false;

void _installCrashReporting() {
  _crashReportingReady = true;

  // Framework errors (layout overflows, build exceptions) are reported to
  // Crashlytics as non-fatal. Flutter recovers from them, so they are not
  // crashes and must not be logged as such.
  FlutterError.onError = (details) {
    if (kDebugMode) FlutterError.presentError(details);
    FirebaseCrashlytics.instance.recordFlutterError(details);
  };

  // Uncaught async errors from the engine: report and mark as handled.
  PlatformDispatcher.instance.onError = (error, stack) {
    _recordNonFatal(error, stack, reason: 'uncaught async error');
    return true;
  };

  // In release builds, a widget that fails to build shows an empty space
  // instead of the grey error box.
  if (kReleaseMode) {
    ErrorWidget.builder = (details) => const SizedBox.shrink();
  }
}

void _reportZoneError(Object error, StackTrace stack) {
  debugPrint('Uncaught error: $error');
  _recordNonFatal(error, stack, reason: 'uncaught zone error');
}

void _recordNonFatal(Object error, StackTrace? stack, {String? reason}) {
  if (!_crashReportingReady) return;
  try {
    FirebaseCrashlytics.instance
        .recordError(error, stack, reason: reason, fatal: false);
  } catch (_) {
    // Reporting must never throw.
  }
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  ThemeMode _themeMode = FlutterFlowTheme.themeMode;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;
  String getRoute([RouteMatch? routeMatch]) {
    final RouteMatch lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.path;
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches
          .map((e) => getRoute(e))
          .toList();
  late Stream<BaseAuthUser> userStream;

  final authUserSub = authenticatedUserStream.listen((_) {});

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    userStream = smashStackFirebaseUserStream()
      ..listen((user) {
        _appStateNotifier.update(user);
      });
    jwtTokenStream.listen((_) {});
    Future.delayed(
      Duration(milliseconds: 4000),
      () => _appStateNotifier.stopShowingSplashImage(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    authUserSub.cancel();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      RevenueCatService().updatePurchaseStatus();
    }
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = mode;
        FlutterFlowTheme.saveThemeMode(mode);
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Smash Stack',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: false,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: false,
      ),
      themeMode: _themeMode,
      routerConfig: _router,
    );
  }
}
