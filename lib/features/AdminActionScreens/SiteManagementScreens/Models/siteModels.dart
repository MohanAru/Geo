class SiteModel {
  final String siteId;
  final String siteName;
  final String siteType;

  final double circleLat;
  final double circleLng;
  final double circleRadius;

  final List<SitePolygonPoint> polygons;
  final DateTime createdDate;

  SiteModel({
    required this.siteId,
    required this.siteName,
    required this.siteType,
    required this.circleLat,
    required this.circleLng,
    required this.circleRadius,
    required this.polygons,
    required this.createdDate,
  });

  factory SiteModel.fromJson(Map<String, dynamic> json) {
    return SiteModel(
      siteId: json['siteId'] as String,
      siteName: json['SiteName'] as String,
      siteType: json['SiteType'] as String,
      circleLat: (json['circle_Lat'] as num).toDouble(),
      circleLng: (json['circle_Lng'] as num).toDouble(),
      circleRadius: (json['circle_radius'] as num).toDouble(),
      polygons: (json['polygons'] as List<dynamic>? ?? [])
          .map((e) => SitePolygonPoint.fromJson(e))
          .toList(),
      createdDate: _parseDate(json['createdDate']),
    );
  }

  static DateTime _parseDate(String raw) {
    // Supports "20.12.2020"
    final parts = raw.split('.');
    return DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
  }
}

class SitePolygonPoint {
  final double lat;
  final double lng;

  SitePolygonPoint({required this.lat, required this.lng});

  factory SitePolygonPoint.fromJson(Map<String, dynamic> json) {
    return SitePolygonPoint(
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );
  }
}

final site = SiteModel.fromJson({
  "siteId": "COM1123",
  "SiteName": "Seyasoftech",
  "SiteType": "Company",
  "circle_Lat": 13.0677,
  "circle_Lng": 77.6077,
  "circle_radius": 50.0,
  "polygons": [
    {"lat": 13.0680, "lng": 77.6070},
    {"lat": 13.0685, "lng": 77.6080},
    {"lat": 13.0675, "lng": 77.6085},
    {"lat": 13.0670, "lng": 77.6075},
  ],
  "createdDate": "20.12.2020",
});
