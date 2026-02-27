import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/siteEngineersModels.dart';

class DeliveryPersonHomeModel {
  final DateTime date;
  final User user;
  final Attendance attendance;
  final DeliverySummary summary;
  final CurrentTask? currentTask;
  final List<DeliveryTimelineItem> timeline;

  DeliveryPersonHomeModel({
    required this.date,
    required this.user,
    required this.attendance,
    required this.summary,
    required this.timeline,
    this.currentTask,
  });

  factory DeliveryPersonHomeModel.fromJson(Map<String, dynamic> json) {
    return DeliveryPersonHomeModel(
      date: DateTime.parse(json["date"]),
      user: User.fromJson(json["user"]),
      attendance: Attendance.fromJson(json["attendance"]),
      summary: DeliverySummary.fromJson(json["summary"]),
      currentTask: json["currentTask"] != null
          ? CurrentTask.fromJson(json["currentTask"])
          : null,
      timeline: (json["timeline"] as List)
          .map((e) => DeliveryTimelineItem.fromJson(e))
          .toList(),
    );
  }
}

class DeliverySummary {
  final int totalDeliveries;
  final int completedDeliveries;
  final int pendingDeliveries;
  final String workingTime;
  final String travelTime;
  final double totalDistanceKm;

  DeliverySummary({
    required this.totalDeliveries,
    required this.completedDeliveries,
    required this.pendingDeliveries,
    required this.workingTime,
    required this.travelTime,
    required this.totalDistanceKm,
  });

  factory DeliverySummary.fromJson(Map<String, dynamic> json) {
    return DeliverySummary(
      totalDeliveries: json["totalDeliveries"],
      completedDeliveries: json["completedDeliveries"],
      pendingDeliveries: json["pendingDeliveries"],
      workingTime: json["workingTime"],
      travelTime: json["travelTime"],
      totalDistanceKm: (json["totalDistanceKm"] as num).toDouble(),
    );
  }
}

class CurrentTask {
  final String orderId;
  final String customerName;
  final String location;

  CurrentTask({
    required this.orderId,
    required this.customerName,
    required this.location,
  });

  factory CurrentTask.fromJson(Map<String, dynamic> json) {
    return CurrentTask(
      orderId: json["orderId"],
      customerName: json["customerName"],
      location: json["location"],
    );
  }
}

class DeliveryTimelineItem {
  final String orderId;
  final String customer;
  final String? checkIn;
  final String? checkOut;
  final String status;

  DeliveryTimelineItem({
    required this.orderId,
    required this.customer,
    required this.status,
    this.checkIn,
    this.checkOut,
  });

  factory DeliveryTimelineItem.fromJson(Map<String, dynamic> json) {
    return DeliveryTimelineItem(
      orderId: json["orderId"],
      customer: json["customer"],
      status: json["status"],
      checkIn: json["checkIn"],
      checkOut: json["checkOut"],
    );
  }
}
