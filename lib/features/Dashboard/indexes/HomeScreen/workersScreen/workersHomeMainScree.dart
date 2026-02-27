import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/deliveryPersonModel.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/widgets/attendanceStatuscard.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class WorkersMainHomeScreen extends StatelessWidget {
  final DeliveryPersonHomeModel data;

  const WorkersMainHomeScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AttendanceCard(attendance: data.attendance),

        const SizedBox(height: 12),

        /// ===============================
        /// 🔹 ACTION LIST
        /// ===============================
        ///
        _WorkerActionCard(
          icon: Icons.history_outlined,
          title: 'Attendance History',
          subtitle: 'View your previous attendance records',
          onTap: () {
            // Navigate to Attendance History screen
            context.router.push(const AttendanceHistoryRoute());
          },
        ),

        // const SizedBox(height: 16),

        // _WorkerActionCard(
        //   icon: Icons.location_on_outlined,
        //   title: 'My Location Activity',
        //   subtitle: 'View tracked location points for today',
        //   onTap: () {
        //     // Navigate to tracking / map screen
        //   },
        // ),
        const SizedBox(height: 16),

        _WorkerActionCard(
          icon: Icons.person_outline,
          title: 'My Profile',
          subtitle: 'View your profile and assigned manager',
          onTap: () {
            // Navigate to Profile screen
            context.router.push(const MyProfileRoute());
          },
        ),
      ],
    );
  }
}

class _WorkerActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _WorkerActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Theme.of(context).primaryColor),
              ),

              const SizedBox(width: 16),

              /// Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTheme.bodyTitle(context)),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: AppTheme.bodycontentStyle(
                        context,
                      ).copyWith(color: Theme.of(context).hintColor),
                    ),
                  ],
                ),
              ),

              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
