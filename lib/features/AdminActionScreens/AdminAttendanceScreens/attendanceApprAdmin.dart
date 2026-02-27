import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocationpro/core/services/locationService.dart';
import 'package:geolocationpro/core/services/location_service_provider.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/adminMainScreen.dart';
import 'package:geolocationpro/models/attendanceAdminModel.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

final reverseGeocodeProvider = FutureProvider.family<LocationMeta, String>((
  ref,
  key,
) async {
  await Future.delayed(const Duration(milliseconds: 1000));
  final parts = key.split(',');

  final latitude = double.parse(parts[0]);
  final longitude = double.parse(parts[1]);

  return ref.read(locationServiceProvider).resolveAddress(latitude, longitude);
});

@RoutePage()
class ManagerAttendanceApprovalScreen extends ConsumerStatefulWidget {
  const ManagerAttendanceApprovalScreen({super.key});

  @override
  ConsumerState<ManagerAttendanceApprovalScreen> createState() =>
      _ManagerAttendanceApprovalScreenState();
}

class _ManagerAttendanceApprovalScreenState
    extends ConsumerState<ManagerAttendanceApprovalScreen>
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
    final listAsync = ref.watch(managerAttendanceListProvider);

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          'Manager Attendance Approval',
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
      body: Container(
        color: Colors.white,
        child: listAsync.when(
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
      ),
    );
  }
}

class _AttendanceList extends StatelessWidget {
  final List<ManagerAttendance> list;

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
      itemBuilder: (_, i) => AttendanceApprovalCard(attendance: list[i]),
    );
  }
}

class AttendanceApprovalCard extends ConsumerStatefulWidget {
  final ManagerAttendance attendance;

  const AttendanceApprovalCard({super.key, required this.attendance});

  @override
  ConsumerState<AttendanceApprovalCard> createState() =>
      _AttendanceApprovalCardState();
}

class _AttendanceApprovalCardState
    extends ConsumerState<AttendanceApprovalCard> {
  late AttendanceType _type;

  bool get isPending =>
      widget.attendance.approvalStatus == ApprovalStatus.pending;

  bool get isAutoApproved =>
      widget.attendance.approvalStatus == ApprovalStatus.autoApproved;
  bool showLocationDetails = false;
  @override
  void initState() {
    super.initState();
    _type = widget.attendance.attendanceType;
  }

  @override
  Widget build(BuildContext context) {
    final locationKey =
        '${widget.attendance.latitude},${widget.attendance.longitude}';

    final locAsync = ref.watch(reverseGeocodeProvider(locationKey));

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isAutoApproved ? Colors.green.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ============================
            /// HEADER
            /// ============================
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.attendance.managerName,
                        style: AppTheme.bodycontentStyle(
                          context,
                        ).copyWith(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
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

            /// ============================
            /// TIME ROW (COMPACT)
            /// ============================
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

            const SizedBox(height: 10),

            /// ============================
            /// LOCATION (COLLAPSIBLE)
            /// ============================
            locAsync.when(
              loading: () => Text(
                "📍 Resolving location...",
                style: AppTheme.bodycontentStyle(context),
              ),
              error: (_, __) => Text(
                "📍 Location unavailable",
                style: AppTheme.bodycontentStyle(context),
              ),
              data: (loc) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        showLocationDetails = !showLocationDetails;
                      });
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, size: 16),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            loc.placeName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.bodycontentStyle(context),
                          ),
                        ),
                        Icon(
                          showLocationDetails
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                        ),
                      ],
                    ),
                  ),

                  if (showLocationDetails) ...[
                    const SizedBox(height: 6),
                    Text(
                      loc.address,
                      style: AppTheme.bodycontentStyle(context),
                    ),
                    if (loc.landmark.isNotEmpty)
                      Text(
                        "Landmark: ${loc.landmark}",
                        style: AppTheme.bodycontentStyle(context),
                      ),
                    Text(
                      "Lat: ${widget.attendance.latitude}, "
                      "Lng: ${widget.attendance.longitude}",
                      style: AppTheme.bodycontentStyle(
                        context,
                      ).copyWith(fontSize: 11),
                    ),
                  ],
                ],
              ),
            ),

            /// ============================
            /// ATTENDANCE TYPE (PENDING ONLY)
            /// ============================
            if (isPending) ...[
              const SizedBox(height: 12),
              Text(
                "Attendance Type",
                style: AppTheme.bodycontentStyle(
                  context,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 5.h),
              _attendanceTypeSelector(),
            ],

            /// ============================
            /// ACTIONS (PENDING ONLY)
            /// ============================
            if (isPending) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _approve(widget.attendance.id),
                      child: Text(
                        "Approve",
                        style: AppTheme.bodycontentStyle(context),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _reject(widget.attendance.id),
                      child: Text(
                        "Reject",
                        style: AppTheme.bodycontentStyle(context),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  // AttendanceType _type = AttendanceType.fullDay;
  bool _isAfter(TimeOfDay a, TimeOfDay b) {
    return a.hour > b.hour || (a.hour == b.hour && a.minute > b.minute);
  }

  TimeOfDay? _permissionFrom;
  TimeOfDay? _permissionTo;
  final TextEditingController _permissionReasonCtrl = TextEditingController();

  Widget _attendanceTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ============================
        /// TYPE SELECTION ROW
        /// ============================
        Row(
          children: AttendanceType.values.map((t) {
            final bool selected = _type == t;

            Color bgColor;
            Color borderColor;
            IconData icon;

            switch (t) {
              case AttendanceType.fullDay:
                bgColor = Colors.green.shade50;
                borderColor = Colors.green.shade700;
                icon = Icons.check_circle_outline;
                break;

              case AttendanceType.halfDay:
                bgColor = Colors.orange.shade50;
                borderColor = Colors.orange.shade700;
                icon = Icons.access_time;
                break;

              case AttendanceType.permission:
                bgColor = Colors.blue.shade50;
                borderColor = Colors.blue.shade700;
                icon = Icons.info_outline;
                break;
            }

            return Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  setState(() {
                    _type = t;

                    // reset permission fields if switching away
                    if (t != AttendanceType.permission) {
                      _permissionFrom = null;
                      _permissionTo = null;
                      _permissionReasonCtrl.clear();
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selected ? bgColor : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected ? borderColor : Colors.grey.shade300,
                      width: selected ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        icon,
                        size: 18,
                        color: selected ? borderColor : Colors.grey,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        t.name.toUpperCase(),
                        style: AppTheme.bodycontentStyle(context).copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: selected ? borderColor : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        /// ============================
        /// PERMISSION EXTRA FIELDS
        /// ============================
        if (_type == AttendanceType.permission) ...[
          const SizedBox(height: 16),

          /// Time Selection
          Row(
            children: [
              Expanded(
                child: _timePickerTile(
                  label: 'From',
                  time: _permissionFrom,
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: _permissionFrom ?? TimeOfDay.now(),
                    );

                    if (picked == null) return;

                    // ❌ If To exists & picked >= To → invalid
                    if (_permissionTo != null &&
                        !_isAfter(_permissionTo!, picked)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('From time must be before To time'),
                        ),
                      );
                      return;
                    }

                    setState(() => _permissionFrom = picked);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _timePickerTile(
                  label: 'To',
                  time: _permissionTo,
                  onTap: () async {
                    if (_permissionFrom == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select From time first'),
                        ),
                      );
                      return;
                    }

                    final picked = await showTimePicker(
                      context: context,
                      initialTime:
                          _permissionTo ??
                          _permissionFrom!.replacing(
                            minute: _permissionFrom!.minute + 1,
                          ),
                    );

                    if (picked == null) return;

                    // ❌ Must be after From
                    if (!_isAfter(picked, _permissionFrom!)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('To time must be after From time'),
                        ),
                      );
                      return;
                    }

                    setState(() => _permissionTo = picked);
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Reason
          TextField(
            controller: _permissionReasonCtrl,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Enter permission reason',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: const Icon(Icons.edit_note),
            ),
          ),
        ],
      ],
    );
  }

  Widget _timePickerTile({
    required String label,
    required TimeOfDay? time,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
          color: time != null ? Colors.blue.shade50 : null,
        ),
        child: Row(
          children: [
            const Icon(Icons.schedule, size: 18),
            const SizedBox(width: 8),
            Text(
              time != null ? time.format(context) : label,
              style: AppTheme.bodycontentStyle(context).copyWith(
                fontWeight: time != null ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _approve(int id) {
    /// API payload:
    /// {
    ///   attendanceId: id,
    ///   attendanceType: _type.name
    /// }
  }

  void _reject(int id) {
    /// show remarks bottom sheet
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
      child: Text(
        'AUTO APPROVED',
        style: AppTheme.bodycontentStyle(context).copyWith(),
      ),
    );
  }
}
