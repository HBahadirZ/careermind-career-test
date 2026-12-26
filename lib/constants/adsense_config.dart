/// Google AdSense IDs for the web build.
///
/// 1. Sign up at https://www.google.com/adsense/
/// 2. Add and verify your site (e.g. your Firebase Hosting domain)
/// 3. Create a **Display** ad unit and copy:
///    - Publisher ID (`ca-pub-…`) → [publisherId]
///    - Ad slot ID (numeric, from `data-ad-slot`) → [bannerSlotId]
abstract final class AdsenseConfig {
  static const publisherId = 'ca-pub-1783140013245883';

  /// Create a Display ad unit in AdSense and paste the numeric slot ID here.
  static const bannerSlotId = '0000000000';

  /// Leaderboard height; width is computed responsively in [WebBannerAd].
  static const bannerHeight = 90.0;

  static const maxBannerWidth = 728.0;
  static const minBannerWidth = 320.0;

  static bool get hasPublisherId => publisherId.isNotEmpty;

  static bool get hasBannerSlot => bannerSlotId != '0000000000';

  /// Manual bottom banners need both publisher ID and a display ad slot.
  static bool get isConfigured => hasPublisherId && hasBannerSlot;
}
