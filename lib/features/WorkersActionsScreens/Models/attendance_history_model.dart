class AttendanceHistory {
  final int attendanceId;
  final DateTime date;
  final String siteName;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final String status;

  AttendanceHistory({
    required this.attendanceId,
    required this.date,
    required this.siteName,
    required this.checkInTime,
    this.checkOutTime,
    required this.status,
  });

  /// Factory for API later
  factory AttendanceHistory.fromJson(Map<String, dynamic> json) {
    return AttendanceHistory(
      attendanceId: json['attendanceId'],
      date: DateTime.parse(json['date']),
      siteName: json['siteName'],
      checkInTime: DateTime.parse(json['checkInTime']),
      checkOutTime: json['checkOutTime'] != null
          ? DateTime.parse(json['checkOutTime'])
          : null,
      status: json['status'],
    );
  }
}
