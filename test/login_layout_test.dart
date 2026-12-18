// Regression test for the launch-screen RenderFlex overflow that Crashlytics
// reported on 2.0.9 (13). The login screen is the first thing a fresh install
// (and a Play reviewer) sees, so it must lay out cleanly on every common
// screen shape and with large system fonts.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smash_stack/flutter_flow/flutter_flow_theme.dart';
import 'package:smash_stack/pages/login/login_widget.dart';

const _screens = <String, Size>{
  'small phone portrait': Size(320, 568),
  'phone portrait': Size(360, 640),
  'phone landscape': Size(640, 360),
  'small phone landscape': Size(568, 320),
  'tablet portrait': Size(800, 1280),
  'tablet landscape': Size(1280, 800),
  'foldable': Size(673, 841),
};

void main() {
  setUpAll(() async {
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({});
    await FlutterFlowTheme.initialize();
  });

  for (final screen in _screens.entries) {
    for (final scale in [1.0, 1.5]) {
      testWidgets('login fits on ${screen.key} at text scale $scale',
          (tester) async {
        tester.view.physicalSize = screen.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        final overflows = <String>[];
        final previous = FlutterError.onError;
        FlutterError.onError = (details) {
          final message = details.exceptionAsString();
          if (message.contains('overflowed')) {
            overflows.add(message.split('\n').first);
          }
          // Anything else (missing bundled font weights with runtime
          // fetching off) is not what this test checks.
        };
        try {
          await tester.pumpWidget(MediaQuery(
            data: MediaQueryData(
              size: screen.value,
              textScaler: TextScaler.linear(scale),
            ),
            child: const MaterialApp(home: LoginWidget()),
          ));
          // Let google_fonts finish loading bundled fonts for real, then lay
          // out again with them.
          await tester.runAsync(
              () => Future<void>.delayed(const Duration(milliseconds: 300)));
          await tester.pump(const Duration(seconds: 2));
        } finally {
          FlutterError.onError = previous;
        }
        while (tester.takeException() != null) {}

        expect(overflows, isEmpty);
        expect(find.text('Continue with Google'), findsOneWidget);
      });
    }
  }
}
