import 'package:flutter/material.dart';
import 'package:flutter_adsense/flutter_adsense.dart';

import '../constants/adsense_config.dart';
import '../services/adsense_service.dart';

/// Responsive AdSense banner; hidden on non-web or until IDs are configured.
class WebBannerAd extends StatelessWidget {
  const WebBannerAd({super.key});

  @override
  Widget build(BuildContext context) {
    if (!adsenseService.isReady) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
                .clamp(AdsenseConfig.minBannerWidth, AdsenseConfig.maxBannerWidth)
            : AdsenseConfig.maxBannerWidth;

        return Center(
          child: AdsenseWidget(
            adClient: AdsenseConfig.publisherId,
            adSlot: AdsenseConfig.bannerSlotId,
            width: width,
            height: AdsenseConfig.bannerHeight,
            adFormat: 'auto',
            fullWidthResponsive: true,
          ),
        );
      },
    );
  }
}
