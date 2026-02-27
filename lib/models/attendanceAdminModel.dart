enum AttendanceType { fullDay, halfDay, permission }

enum ApprovalStatus { pending, autoApproved, rejected, approved }

class ManagerAttendance {
  final int id;
  final String managerName;
  final String siteName;
  final String checkIn;
  final String? checkOut;
  final String duration;
  final double latitude;
  final double longitude;

  AttendanceType attendanceType;
  final ApprovalStatus approvalStatus;
  final bool geoFenceValidated;

  ManagerAttendance({
    required this.id,
    required this.managerName,
    required this.siteName,
    required this.checkIn,
    this.checkOut,
    required this.duration,
    required this.latitude,
    required this.longitude,
    required this.attendanceType,
    required this.approvalStatus,
    required this.geoFenceValidated,
  });
}
