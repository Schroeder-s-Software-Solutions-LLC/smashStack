import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart';

import 'ad_config.dart';
import 'ad_consent_service.dart';

class AdService {
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  InterstitialAd? _interstitialAd;
  bool _isAdLoaded = false;
  bool _sdkStarted = false;

  String get interstitialAdUnitId => AdConfig.interstitialAdUnitId;

  /// True when an ad unit is configured for this build. Release builds with
  /// no production unit set run with ads off.
  bool get adsEnabled => AdConfig.adsEnabled;

  /// Gathers ad consent (Google UMP) first, and only starts the Mobile Ads
  /// SDK and requests ads once consent allows it.
  Future<void> init() async {
    if (kIsWeb || !adsEnabled) return;
    try {
      await AdConsentService.instance.gatherConsent();
      await _startAdsIfAllowed();
    } catch (e) {
      debugPrint('AdService: init failed: $e');
    }
  }

  /// Call after the user changes their choice in the privacy options form.
  Future<void> onConsentChanged() => _startAdsIfAllowed();

  Future<void> _startAdsIfAllowed() async {
    if (_sdkStarted) return;
    if (!await AdConsentService.instance.canRequestAds()) return;
    _sdkStarted = true;
    await MobileAds.instance.initialize();
    loadInterstitialAd();
  }

  void loadInterstitialAd() {
    if (kIsWeb || !adsEnabled || !_sdkStarted) return;
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isAdLoaded = true;
          _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              _isAdLoaded = false;
              loadInterstitialAd();
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              _isAdLoaded = false;
              loadInterstitialAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          _isAdLoaded = false;
        },
      ),
    );
  }

  void showInterstitialAd() {
    if (!adsEnabled || !_sdkStarted) return;
    if (_isAdLoaded && _interstitialAd != null) {
      _interstitialAd!.show();
    } else {
      loadInterstitialAd();
    }
  }
}
