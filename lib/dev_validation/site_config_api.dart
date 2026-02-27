import 'package:geolocationpro/dev_validation/site_config.dart';

class SiteConfigApi {
  Future<SiteConfig> fetchSiteConfig(String siteId) async {
    // ⏳ Simulate network delay (optional, realistic)
    await Future.delayed(const Duration(milliseconds: 300));

    // 🔒 TEMP DEV HARDCODE (Admin-config simulation)
    return SiteConfig(
      circleLat: 13.0559565,
      circleLng: 80.248451,
      radiusMeters: 30, // realistic indoor radius

      minAltitude: -10, // Office altitude range
      maxAltitude: 10,

      polygon: [
        LatLng(13.05620, 80.24820),
        LatLng(13.05620, 80.24930),
        LatLng(13.05510, 80.24930),
        LatLng(13.05510, 80.24820),
      ],
    );
  }
}
