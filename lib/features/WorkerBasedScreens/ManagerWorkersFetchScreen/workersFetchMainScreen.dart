import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/userRole.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/homeMainScreen.dart';
import 'package:geolocationpro/features/WorkerBasedScreens/ManagerWorkersFetchScreen/Models/workersFetchModel.dart';
import 'package:geolocationpro/features/WorkerBasedScreens/ManagerWorkersFetchScreen/providers/workerFetchProvider.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class MyWorkersScreen extends ConsumerWidget {
  const MyWorkersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(selectedUserRoleProvider);
    final workersAsync = ref.watch(myWorkersProvider);

    final title = role == UserRole.admin ? 'All Workers' : 'My Workers';

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: AppTheme.bodyTitle(context)),
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
      ),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: workersAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text(e.toString())),
          data: (workers) {
            if (workers.isEmpty) {
              return Center(
                child: Text(
                  role == UserRole.admin
                      ? 'No workers found in organisation'
                      : 'No workers assigned to you',
                  style: AppTheme.bodyTitle(context),
                ),
              );
            }

            return ListView.separated(
              itemCount: workers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _WorkerCard(worker: workers[i]),
            );
          },
        ),
      ),
    );
  }
}

class _WorkerCard extends StatelessWidget {
  final ManagerWorker worker;

  const _WorkerCard({required this.worker});

  Color _statusColor(WorkerAttendanceStatus status) {
    switch (status) {
      case WorkerAttendanceStatus.checkedIn:
        return Colors.green;
      case WorkerAttendanceStatus.checkedOut:
        return Colors.blueGrey;
      case WorkerAttendanceStatus.notCheckedIn:
        return Colors.orange;
    }
  }

  String _statusText(WorkerAttendanceStatus status) {
    switch (status) {
      case WorkerAttendanceStatus.checkedIn:
        return 'CHECKED IN';
      case WorkerAttendanceStatus.checkedOut:
        return 'CHECKED OUT';
      case WorkerAttendanceStatus.notCheckedIn:
        return 'NOT CHECKED IN';
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: scheme.primary.withOpacity(0.1),
            child: Text(
              worker.name[0].toUpperCase(),
              style: AppTheme.bodyTitle(
                context,
              ).copyWith(color: scheme.primary),
            ),
          ),
          const SizedBox(width: 16),

          /// Worker Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(worker.name, style: AppTheme.bodyTitle(context)),
                const SizedBox(height: 4),
                Text(
                  'Emp ID: ${worker.employeeCode}',
                  style: AppTheme.bodycontentStyle(context),
                ),
                if (worker.currentSiteName != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Current Site: ${worker.currentSiteName}',
                    style: AppTheme.bodycontentStyle(
                      context,
                    ).copyWith(color: Colors.grey),
                  ),
                ],
              ],
            ),
          ),

          /// Status
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _statusColor(
                    worker.attendanceStatus,
                  ).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _statusText(worker.attendanceStatus),
                  style: AppTheme.bodycontentStyle(context).copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _statusColor(worker.attendanceStatus),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                worker.isActive ? 'ACTIVE' : 'INACTIVE',
                style: AppTheme.bodycontentStyle(context).copyWith(
                  fontSize: 11,
                  color: worker.isActive ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
