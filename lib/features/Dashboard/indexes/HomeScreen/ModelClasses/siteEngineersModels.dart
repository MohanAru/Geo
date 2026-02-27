import 'dart:convert';

SiteEngineerHomeModel siteEngineerHomeModelFromJson(String str) =>
    SiteEngineerHomeModel.fromJson(json.decode(str));

String siteEngineerHomeModelToJson(SiteEngineerHomeModel data) =>
    json.encode(data.toJson());

class SiteEngineerHomeModel {
  final DateTime date;
  final User user;
  final Attendance attendance;
  final AssignedSite assignedSite;
  final Movement movement;
  final Summary summary;
  final List<TimelineItem> timeline;

  SiteEngineerHomeModel({
    required this.date,
    required this.user,
    required this.attendance,
    required this.assignedSite,
    required this.movement,
    required this.summary,
    required this.timeline,
  });

  factory SiteEngineerHomeModel.fromJson(Map<String, dynamic> json) {
    return SiteEngineerHomeModel(
      date: DateTime.parse(json["date"]),
      user: User.fromJson(json["user"]),
      attendance: Attendance.fromJson(json["attendance"]),
      assignedSite: AssignedSite.fromJson(json["assignedSite"]),
      movement: Movement.fromJson(json["movement"]),
      summary: Summary.fromJson(json["summary"]),
      timeline: (json["timeline"] as List)
          .map((e) => TimelineItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "date": date.toIso8601String().split('T').first,
    "user": user.toJson(),
    "attendance": attendance.toJson(),
    "assignedSite": assignedSite.toJson(),
    "movement": movement.toJson(),
    "summary": summary.toJson(),
    "timeline": timeline.map((e) => e.toJson()).toList(),
  };
}

class User {
  final String userId;
  final String name;
  final String role;

  User({required this.userId, required this.name, required this.role});

  factory User.fromJson(Map<String, dynamic> json) =>
      User(userId: json["userId"], name: json["name"], role: json["role"]);

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "name": name,
    "role": role,
  };
}

class Attendance {
  final bool isCheckedIn;
  final String checkInTime;
  final String currentStatus;

  Attendance({
    required this.isCheckedIn,
    required this.checkInTime,
    required this.currentStatus,
  });

  factory Attendance.fromJson(Map<String, dynamic> json) => Attendance(
    isCheckedIn: json["isCheckedIn"],
    checkInTime: json["checkInTime"],
    currentStatus: json["currentStatus"],
  );

  Map<String, dynamic> toJson() => {
    "isCheckedIn": isCheckedIn,
    "checkInTime": checkInTime,
    "currentStatus": currentStatus,
  };
}

class AssignedSite {
  final String siteId;
  final String siteName;
  final String location;
  final int geoFenceRadius;

  AssignedSite({
    required this.siteId,
    required this.siteName,
    required this.location,
    required this.geoFenceRadius,
  });

  factory AssignedSite.fromJson(Map<String, dynamic> json) => AssignedSite(
    siteId: json["siteId"],
    siteName: json["siteName"],
    location: json["location"],
    geoFenceRadius: json["geoFenceRadius"],
  );

  Map<String, dynamic> toJson() => {
    "siteId": siteId,
    "siteName": siteName,
    "location": location,
    "geoFenceRadius": geoFenceRadius,
  };
}

class Movement {
  final String startedFrom;
  final bool directToSite;
  final String reachedSiteAt;
  final double distanceTravelledKm;

  Movement({
    required this.startedFrom,
    required this.directToSite,
    required this.reachedSiteAt,
    required this.distanceTravelledKm,
  });

  factory Movement.fromJson(Map<String, dynamic> json) => Movement(
    startedFrom: json["startedFrom"],
    directToSite: json["directToSite"],
    reachedSiteAt: json["reachedSiteAt"],
    distanceTravelledKm: (json["distanceTravelledKm"] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "startedFrom": startedFrom,
    "directToSite": directToSite,
    "reachedSiteAt": reachedSiteAt,
    "distanceTravelledKm": distanceTravelledKm,
  };
}

class Summary {
  final String onSiteTime;
  final String travelTime;
  final String breakTime;
  final double totalDistanceKm;

  Summary({
    required this.onSiteTime,
    required this.travelTime,
    required this.breakTime,
    required this.totalDistanceKm,
  });

  factory Summary.fromJson(Map<String, dynamic> json) => Summary(
    onSiteTime: json["onSiteTime"],
    travelTime: json["travelTime"],
    breakTime: json["breakTime"],
    totalDistanceKm: (json["totalDistanceKm"] as num).toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "onSiteTime": onSiteTime,
    "travelTime": travelTime,
    "breakTime": breakTime,
    "totalDistanceKm": totalDistanceKm,
  };
}

class TimelineItem {
  final String type;
  final String? time;
  final String? location;
  final String? from;
  final String? to;
  final String? startTime;
  final String? endTime;
  final double? distanceKm;
  final String? siteId;

  TimelineItem({
    required this.type,
    this.time,
    this.location,
    this.from,
    this.to,
    this.startTime,
    this.endTime,
    this.distanceKm,
    this.siteId,
  });

  factory TimelineItem.fromJson(Map<String, dynamic> json) => TimelineItem(
    type: json["type"],
    time: json["time"],
    location: json["location"],
    from: json["from"],
    to: json["to"],
    startTime: json["startTime"],
    endTime: json["endTime"],
    distanceKm: json["distanceKm"] != null
        ? (json["distanceKm"] as num).toDouble()
        : null,
    siteId: json["siteId"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "time": time,
    "location": location,
    "from": from,
    "to": to,
    "startTime": startTime,
    "endTime": endTime,
    "distanceKm": distanceKm,
    "siteId": siteId,
  };
}
