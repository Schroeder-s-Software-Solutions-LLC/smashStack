import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Ad consent through Google's User Messaging Platform (UMP).
///
/// On every launch the app asks UMP whether this user needs a consent
/// message (for example in the EEA, the UK or Switzerland, or a US state
/// message if one is set up in AdMob > Privacy & messaging). If one is
/// needed and not yet answered, UMP shows Google's consent form. The Mobile
/// Ads SDK then reads the stored choice itself: ads are personalized only
/// where the user consented, and limited or non-personalized otherwise.
///
/// Ads are requested only when [canRequestAds] is true, and users can change
/// their choice later from the profile page through [showPrivacyOptionsForm].
class AdConsentService {
  AdConsentService._();
  static final AdConsentService instance = AdConsentService._();

  Future<void>? _gathering;

  /// Requests the latest consent status and shows the consent form if it is
  /// required. Safe to call more than once; concurrent calls share one run.
  Future<void> gatherConsent() {
    if (kIsWeb) return Future.value();
    return _gathering ??= _gather().whenComplete(() => _gathering = null);
  }

  Future<void> _gather() {
    final done = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () {
        ConsentForm.loadAndShowConsentFormIfRequired((FormError? error) {
          if (error != null) {
            debugPrint('AdConsent: form error ${error.errorCode}: ${error.message}');
          }
          if (!done.isCompleted) done.complete();
        });
      },
      (FormError error) {
        // Offline or misconfigured. canRequestAds() still reflects any
        // choice stored from an earlier launch.
        debugPrint('AdConsent: info update failed ${error.errorCode}: ${error.message}');
        if (!done.isCompleted) done.complete();
      },
    );
    return done.future;
  }

  /// True once the user has given (or does not need to give) the consent
  /// that lets the app request ads.
  Future<bool> canRequestAds() async {
    if (kIsWeb) return false;
    return ConsentInformation.instance.canRequestAds();
  }

  /// True when the user must be offered a way to change their choice.
  Future<bool> isPrivacyOptionsRequired() async {
    if (kIsWeb) return false;
    final status =
        await ConsentInformation.instance.getPrivacyOptionsRequirementStatus();
    return status == PrivacyOptionsRequirementStatus.required;
  }

  /// Shows the UMP privacy options form so the user can change their choice.
  Future<void> showPrivacyOptionsForm() {
    final done = Completer<void>();
    ConsentForm.showPrivacyOptionsForm((FormError? error) {
      if (error != null) {
        debugPrint('AdConsent: privacy options error ${error.errorCode}: ${error.message}');
      }
      if (!done.isCompleted) done.complete();
    });
    return done.future;
  }
}
