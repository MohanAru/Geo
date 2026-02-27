import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/WorkersActionsScreens/Models/attendance_history_model.dart';
import 'package:geolocationpro/features/WorkersActionsScreens/Providers/attendanceHistoryProvider.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

@RoutePage()
class AttendanceHistoryScreen extends ConsumerWidget {
  const AttendanceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(attendanceHistoryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: Text(
          "Last 7 Days Attendance",
          style: AppTheme.headingStyle(context),
        ),
      ),
      body: historyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (e, _) => Center(
          child: Text(
            "Failed to load attendance",
            style: AppTheme.bodycontentStyle(context),
          ),
        ),

        data: (history) {
          if (history.isEmpty) {
            return Center(
              child: Text(
                "No attendance found",
                style: AppTheme.bodycontentStyle(context),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: history.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = history[index];

              return _AttendanceTile(item: item);
            },
          );
        },
      ),
    );
  }
}

class _AttendanceTile extends StatelessWidget {
  final AttendanceHistory item;

  const _AttendanceTile({required this.item});

  Color get statusColor {
    switch (item.status) {
      case 'APPROVED':
        return Colors.green;
      case 'PENDING':
        return Colors.orange;
      case 'REJECTED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Date + Status
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.date.toString(),
                style: AppTheme.bodyTitle(context).copyWith(),
              ),
              Chip(
                label: Text(
                  item.status,
                  style: AppTheme.bodycontentStyle(
                    context,
                  ).copyWith(color: statusColor),
                ),
                backgroundColor: statusColor.withOpacity(0.1),
                labelStyle: TextStyle(color: statusColor),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            "Site: ${item.siteName}",
            style: AppTheme.bodycontentStyle(context),
          ),
          Text(
            "Check In: ${item.checkInTime}",
            style: AppTheme.bodycontentStyle(context),
          ),
          Text(
            "Check Out: ${item.checkOutTime ?? '--'}",
            style: AppTheme.bodycontentStyle(context),
          ),
        ],
      ),
    );
  }
}
