import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';
import 'package:geolocationpro/models/attendanceAdminModel.dart';

/// TEMP (until backend changes)
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/attendanceManagerModel.dart';

final workerAttendanceListProvider = FutureProvider<List<WorkerAttendance>>((
  ref,
) async {
  await Future.delayed(const Duration(milliseconds: 800)); // mock API delay

  return [
    WorkerAttendance(
      id: 201,
      workerId: 501,
      workerName: "Ramesh Kumar",
      employeeCode: "EMP-501",
      siteId: 11,
      siteName: "Prestige Tech Park",
      checkIn: "09:10 AM",
      checkOut: "06:00 PM",
      duration: "08h 50m",
      latitude: 12.9716,
      longitude: 77.5946,
      geoFenceValidated: true,
      attendanceType: AttendanceType.fullDay,
      approvalStatus: ApprovalStatus.pending,
      createdAt: DateTime.now(),
    ),
    WorkerAttendance(
      id: 202,
      workerId: 502,
      workerName: "Suresh Babu",
      employeeCode: "EMP-502",
      siteId: 12,
      siteName: "Whitefield Site",
      checkIn: "09:30 AM",
      checkOut: "02:00 PM",
      duration: "04h 30m",
      latitude: 12.9698,
      longitude: 77.7500,
      geoFenceValidated: true,
      attendanceType: AttendanceType.halfDay,
      approvalStatus: ApprovalStatus.approved,
      createdAt: DateTime.now(),
    ),
    WorkerAttendance(
      id: 203,
      workerId: 503,
      workerName: "Arun Kumar",
      employeeCode: "EMP-503",
      siteId: 13,
      siteName: "Electronic City",
      checkIn: "10:15 AM",
      checkOut: null,
      duration: "--",
      latitude: 12.8456,
      longitude: 77.6603,
      geoFenceValidated: false,
      attendanceType: AttendanceType.permission,
      approvalStatus: ApprovalStatus.rejected,
      createdAt: DateTime.now(),
    ),
  ];
});

@RoutePage()
class WorkerAttendanceApprovalScreen extends ConsumerStatefulWidget {
  const WorkerAttendanceApprovalScreen({super.key});

  @override
  ConsumerState<WorkerAttendanceApprovalScreen> createState() =>
      _WorkerAttendanceApprovalScreenState();
}

class _WorkerAttendanceApprovalScreenState
    extends ConsumerState<WorkerAttendanceApprovalScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listAsync = ref.watch(workerAttendanceListProvider); // 🔑

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Worker Attendance Approval',
          style: AppTheme.bodyTitle(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: AppTheme.bodycontentStyle(context),
          tabs: const [
            Tab(text: 'Pending'),
            Tab(text: 'Approved'),
            Tab(text: 'Rejected'),
          ],
        ),
      ),
      body: listAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (list) {
          final pending = list
              .where((e) => e.approvalStatus == ApprovalStatus.pending)
              .toList();

          final approved = list
              .where((e) => e.approvalStatus == ApprovalStatus.autoApproved)
              .toList();

          final rejected = list
              .where((e) => e.approvalStatus == ApprovalStatus.rejected)
              .toList();

          return TabBarView(
            controller: _tabController,
            children: [
              _AttendanceList(pending),
              _AttendanceList(approved),
              _AttendanceList(rejected),
            ],
          );
        },
      ),
    );
  }
}

class _AttendanceList extends StatelessWidget {
  final List<WorkerAttendance> list;

  const _AttendanceList(this.list);

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return Center(
        child: Text('No records found', style: AppTheme.bodyTitle(context)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      itemBuilder: (_, i) => WorkerAttendanceApprovalCard(attendance: list[i]),
    );
  }
}

class WorkerAttendanceApprovalCard extends ConsumerStatefulWidget {
  final WorkerAttendance attendance;

  const WorkerAttendanceApprovalCard({super.key, required this.attendance});

  @override
  ConsumerState<WorkerAttendanceApprovalCard> createState() =>
      _WorkerAttendanceApprovalCardState();
}

class _WorkerAttendanceApprovalCardState
    extends ConsumerState<WorkerAttendanceApprovalCard> {
  late AttendanceType _type;
  bool showLocationDetails = false;

  bool get isPending =>
      widget.attendance.approvalStatus == ApprovalStatus.pending;

  bool get isAutoApproved =>
      widget.attendance.approvalStatus == ApprovalStatus.autoApproved;

  @override
  void initState() {
    super.initState();
    _type = widget.attendance.attendanceType;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isAutoApproved ? Colors.green.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.attendance.workerName, // 🔑
                      style: AppTheme.bodycontentStyle(
                        context,
                      ).copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Emp ID: ${widget.attendance.employeeCode}",
                      style: AppTheme.bodycontentStyle(
                        context,
                      ).copyWith(color: Colors.grey),
                    ),
                    Text(
                      widget.attendance.siteName,
                      style: AppTheme.bodycontentStyle(
                        context,
                      ).copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              if (isAutoApproved) const _AutoApprovedBadge(),
            ],
          ),

          const SizedBox(height: 10),

          /// TIME
          Row(
            children: [
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 6),
              Text(
                "${widget.attendance.checkIn} → "
                "${widget.attendance.checkOut ?? "-"}",
                style: AppTheme.bodycontentStyle(context),
              ),
              const Spacer(),
              Text(
                widget.attendance.duration,
                style: AppTheme.bodycontentStyle(
                  context,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),

          /// ATTENDANCE TYPE
          if (isPending) ...[
            const SizedBox(height: 12),
            Text(
              "Attendance Type",
              style: AppTheme.bodycontentStyle(
                context,
              ).copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 6.h),
            _attendanceTypeSelector(context),
          ],

          /// ACTIONS
          if (isPending) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _approve(widget.attendance.id),
                    child: const Text("Approve"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _reject(widget.attendance.id),
                    child: const Text("Reject"),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _attendanceTypeSelector(BuildContext context) {
    return Row(
      children: AttendanceType.values.map((t) {
        final selected = _type == t;
        return Expanded(
          child: InkWell(
            onTap: () => setState(() => _type = t),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: selected ? Colors.blue.shade50 : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selected ? Colors.blue : Colors.grey.shade300,
                ),
              ),
              child: Center(
                child: Text(
                  t.name.toUpperCase(),
                  style: AppTheme.bodycontentStyle(context).copyWith(
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.blue : Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _approve(int id) {
    /// Manager approves Worker attendance
  }

  void _reject(int id) {
    /// Show rejection remarks bottom sheet
  }
}

class _AutoApprovedBadge extends StatelessWidget {
  const _AutoApprovedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text('AUTO VERIFIED'),
    );
  }
}
