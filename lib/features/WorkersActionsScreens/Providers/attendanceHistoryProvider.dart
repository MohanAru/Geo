import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/WorkersActionsScreens/Models/attendance_history_model.dart';

final attendanceHistoryProvider =
    FutureProvider.autoDispose<List<AttendanceHistory>>((ref) async {
      // simulate API delay
      await Future.delayed(const Duration(milliseconds: 800));

      return dummyAttendanceHistory();
    });
List<AttendanceHistory> dummyAttendanceHistory() {
  final today = DateTime.now();

  return List.generate(7, (index) {
    final date = today.subtract(Duration(days: index));

    return AttendanceHistory(
      attendanceId: 1000 + index,
      date: date,
      siteName: "Chennai Office",
      checkInTime: DateTime(date.year, date.month, date.day, 9, 0),
      checkOutTime: index == 0
          ? null // today still working
          : DateTime(date.year, date.month, date.day, 18, 0),
      status: index == 0
          ? "PENDING"
          : index % 2 == 0
          ? "APPROVED"
          : "REJECTED",
    );
  });
}
