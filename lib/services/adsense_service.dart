import 'package:flutter/foundation.dart';

import '../constants/adsense_config.dart';

final adsenseService = AdsenseService();

class AdsenseService {
  bool _initialized = false;

  /// True when manual banner ads can be shown (publisher + ad slot configured).
  bool get isReady => kIsWeb && AdsenseConfig.isConfigured;

  /// AdSense script is loaded from [web/index.html]; no duplicate injection here.
  void initialize() {
    if (!kIsWeb || _initialized || !AdsenseConfig.hasPublisherId) {
      return;
    }
    _initialized = true;
  }
}
