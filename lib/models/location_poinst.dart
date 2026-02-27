class LocationPoint {
  final double latitude;
  final double longitude;
  final double altitude;
  final DateTime timestamp;
  final String source;
  final bool synced;

  LocationPoint({
    required this.latitude,
    required this.longitude,
    this.altitude = 0.0,
    required this.timestamp,
    required this.source,
    this.synced = false,
  });

  /// ===============================
  /// 🔹 JSON (SharedPrefs / API)
  /// ===============================
  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "altitude": altitude,
    "timestamp": timestamp.toIso8601String(),
    "source": source,
    "synced": synced,
  };

  factory LocationPoint.fromJson(Map<String, dynamic> json) {
    return LocationPoint(
      latitude: (json["latitude"] as num).toDouble(),
      longitude: (json["longitude"] as num).toDouble(),
      altitude: (json["altitude"] ?? 0).toDouble(),
      timestamp: DateTime.parse(json["timestamp"]),
      source: json["source"] ?? "",
      synced: json["synced"] ?? false,
    );
  }

  /// ===============================
  /// 🔹 SQLite Support  ✅ IMPORTANT
  /// ===============================
  Map<String, dynamic> toMap() => {
    "latitude": latitude,
    "longitude": longitude,
    "altitude": altitude,
    "timestamp": timestamp.millisecondsSinceEpoch,
    "source": source,
    "synced": synced ? 1 : 0, // ❗ bool → int
  };

  factory LocationPoint.fromMap(Map<String, dynamic> map) {
    int millis;

    if (map["timestamp"] is int) {
      millis = map["timestamp"];
    } else if (map["timestamp"] is String) {
      millis = DateTime.parse(map["timestamp"]).millisecondsSinceEpoch;
    } else {
      millis = DateTime.now().millisecondsSinceEpoch;
    }

    return LocationPoint(
      latitude: (map["latitude"] as num).toDouble(),
      longitude: (map["longitude"] as num).toDouble(),
      altitude: (map["altitude"] ?? 0).toDouble(),
      timestamp: DateTime.fromMillisecondsSinceEpoch(millis),
      source: map["source"] ?? "",
      synced: map["synced"] == 1 || map["synced"] == true,
    );
  }
  LocationPoint markSynced() => LocationPoint(
    latitude: latitude,
    longitude: longitude,
    altitude: altitude,
    timestamp: timestamp,
    source: source,
    synced: true,
  );
}
