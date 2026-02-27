enum WorkerAttendanceStatus { notCheckedIn, checkedIn, checkedOut }

class ManagerWorker {
  final int userId;
  final String employeeCode;
  final String name;
  final String mobile;
  final bool isActive;

  /// Derived from today's attendance
  final WorkerAttendanceStatus attendanceStatus;

  /// Optional (for display only)
  final String? currentSiteName;

  ManagerWorker({
    required this.userId,
    required this.employeeCode,
    required this.name,
    required this.mobile,
    required this.isActive,
    required this.attendanceStatus,
    this.currentSiteName,
  });
}
