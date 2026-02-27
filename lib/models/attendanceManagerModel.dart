import 'package:geolocationpro/models/attendanceAdminModel.dart';

class WorkerAttendance {
  final int id;

  /// Worker info
  final int workerId;
  final String workerName;
  final String employeeCode;

  /// Site info
  final int siteId;
  final String siteName;

  /// Attendance timing
  final String checkIn;
  final String? checkOut;
  final String duration;

  /// Location
  final double latitude;
  final double longitude;
  final bool geoFenceValidated;

  /// Approval
  AttendanceType attendanceType;
  final ApprovalStatus approvalStatus;

  /// Meta
  final DateTime createdAt;

  WorkerAttendance({
    required this.id,
    required this.workerId,
    required this.workerName,
    required this.employeeCode,
    required this.siteId,
    required this.siteName,
    required this.checkIn,
    this.checkOut,
    required this.duration,
    required this.latitude,
    required this.longitude,
    required this.geoFenceValidated,
    required this.attendanceType,
    required this.approvalStatus,
    required this.createdAt,
  });
}
