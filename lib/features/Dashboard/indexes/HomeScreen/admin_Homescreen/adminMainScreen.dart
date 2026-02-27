import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocationpro/features/ActivityPhaseScreens/screen/assign_worker_sites_screen.dart';
import 'package:geolocationpro/features/ActivityPhaseScreens/screen/workers_screen.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAssigningScreens/adminAssignmentMainScreen.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAttendanceScreens/attendanceApprAdmin.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/Models/siteModels.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/location_type_screen.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/siteManagementMainscreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/siteEngineersModels.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/widgets/attendanceStatuscard.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/widgets/summaryCard.dart';
import 'package:geolocationpro/features/WorkerBasedScreens/ManagerWorkersFetchScreen/workersFetchMainScreen.dart';
import 'package:geolocationpro/models/attendanceAdminModel.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

final managerAttendanceListProvider = FutureProvider<List<ManagerAttendance>>((
  ref,
) async {
  // TODO: replace with API call
  return [
    ManagerAttendance(
      id: 1,
      managerName: "John Doe",
      siteName: "Site A",
      checkIn: "9:00 AM",
      duration: "8 hrs",
      latitude: 13.98987,
      longitude: 122.9898,
      attendanceType: AttendanceType.fullDay,
      approvalStatus: ApprovalStatus.pending,
      geoFenceValidated: true,
    ),
    ManagerAttendance(
      id: 1,
      managerName: "Surendar.H",
      siteName: "Site B",
      checkIn: "9:15 AM",
      duration: "8 hrs",
      latitude: 13.98987,
      longitude: 122.9898,
      attendanceType: AttendanceType.fullDay,
      approvalStatus: ApprovalStatus.pending,
      geoFenceValidated: true,
    ),
    ManagerAttendance(
      id: 2,
      managerName: "Jane Smith",
      siteName: "Site B",
      checkIn: "10:00 AM",
      duration: "6 hrs",
      latitude: 14.12345,
      longitude: 121.54321,
      attendanceType: AttendanceType.halfDay,
      approvalStatus: ApprovalStatus.autoApproved,
      geoFenceValidated: false,
    ),
  ];
});

class AdminHomeScreen extends StatefulWidget {
  final SiteEngineerHomeModel data;

  const AdminHomeScreen({super.key, required this.data});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Hello, ${widget.data.user.role}',
              style: AppTheme.headingStyle(context).copyWith(fontSize: 22),
            ),
            // Icon(
            //   Icons.notifications_none,
            //   size: 28,
            //   color: Colors.grey.shade600,
            // ),
          ],
        ),
        Divider(),
        AttendanceCard(attendance: widget.data.attendance),
        SizedBox(height: 14.h),
        _AdminSummaryGrid(),
        SizedBox(height: 24),
        // _AdminActions(),
        // SizedBox(height: 24.h),
        // Text("Today's Activity", style: AppTheme.headingStyle(context)),
        // SizedBox(height: 6.h),
        // Text(
        //   "Check-in, travel, site entry and breaks",
        //   style: AppTheme.bodycontentStyle(
        //     context,
        //   ).copyWith(color: Theme.of(context).hintColor),
        // ),
        // SizedBox(height: 12.h),
        // TimelineWidget(timeline: widget.data.timeline),
      ],
    );
  }
}

class _AdminSummaryGrid extends StatelessWidget {
  const _AdminSummaryGrid();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth <= 0) {
          return const SizedBox.shrink();
        }

        return GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          children: [
            InkWell(
              onTap: () {
                context.router.push(const LocationTypeRoute());
              },
              child: _SummaryCard(
                title: 'Sites\nManaged',
                value: '12',
                icon: Icons.location_city,
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => AdminAssignmentHomeScreen(),
                  ),
                );
              },
              child: _SummaryCard(
                title: 'Managers\nAssigned',
                value: '5',
                icon: Icons.supervisor_account,
              ),
            ),
            InkWell(
              onTap: () {
                // context.router.push(const WorkerAttendanceApprovalRoute());
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MyWorkersScreen()),
                );
                // Navigator.of(context).push(
                //   MaterialPageRoute(builder: (context) => AdminWorkersScreen()),
                // );
              },
              child: _SummaryCard(
                title: 'Workers',
                value: '86',
                icon: Icons.groups,
              ),
            ),
            InkWell(
              onTap: () {
                context.router.push(const ManagerAttendanceApprovalRoute());
              },
              child: _SummaryCard(
                title: 'Manager \nAttendance',
                value: '41',
                icon: Icons.access_time,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _SummaryCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 28,
              // color: Colors.blueAccent,
              fontWeight: FontWeight.w400,
            ),
            const Spacer(),
            Text(value, style: AppTheme.headingStyle(context)),
            Text(
              title,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: AppTheme.bodyTitle(context),
            ),
          ],
        ),
      ),
    );
  }
}
