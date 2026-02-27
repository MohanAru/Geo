import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class ManagerHomeScreen extends StatelessWidget {
  const ManagerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manager ', style: AppTheme.bodyTitle(context)),
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 HEADER
              Text('Manager Actions', style: AppTheme.headingStyle(context)),
              const SizedBox(height: 6),
              Text(
                'Approve worker attendance and manage your assigned team.',
                style: AppTheme.bodycontentStyle(
                  context,
                ).copyWith(color: Theme.of(context).hintColor),
              ),

              const SizedBox(height: 20),

              /// 🔹 GRID ACTIONS
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.85,
                  children: [
                    // _ManagerGridCard(
                    //   icon: Icons.groups_outlined,
                    //   title: 'My Workers',
                    //   subtitle: 'View workers assigned to you',
                    //   color: Colors.indigo,
                    //   onTap: () {
                    //     context.router.push(const MyWorkersRoute());
                    //   },
                    // ),
                    _ManagerGridCard(
                      icon: Icons.history_outlined,
                      title: 'Attendance',
                      subtitle: 'Approve & review attendance',
                      color: Colors.green,
                      onTap: () {
                        context.router.push(
                          const ManagerAttendanceApprovalRoute(),
                        );
                      },
                    ),

                    _ManagerGridCard(
                      icon: Icons.analytics_outlined,
                      title: 'Reports',
                      subtitle: 'Attendance insights (soon)',
                      color: Colors.orange,
                      onTap: () {
                        // Future enhancement
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ManagerGridCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ManagerGridCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ICON
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),

              /// TEXT
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.bodyTitle(context),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.bodycontentStyle(context).copyWith(
                      fontSize: 12,
                      color: Theme.of(context).hintColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
