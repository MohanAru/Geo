class SiteConfig {
  final double circleLat;
  final double circleLng;
  final double radiusMeters;

  final List<LatLng> polygon;

  final double minAltitude;
  final double maxAltitude;

  SiteConfig({
    required this.circleLat,
    required this.circleLng,
    required this.radiusMeters,
    required this.polygon,
    required this.minAltitude,
    required this.maxAltitude,
  });
}

class LatLng {
  final double lat;
  final double lng;

  LatLng(this.lat, this.lng);
}
