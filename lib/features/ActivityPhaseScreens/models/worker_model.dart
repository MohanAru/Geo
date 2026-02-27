enum WorkerStatus { notCheckedIn, working, pendingApproval, approved, rejected }

class Worker {
  final String id;
  final String employeeCode;
  final String name;
  final String siteName;
  final DateTime? checkInTime;
  final WorkerStatus status;

  Worker({
    required this.id,
    required this.employeeCode,
    required this.name,
    required this.siteName,
    required this.status,
    this.checkInTime,
  });
}
