import 'package:flutter/material.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAssigningScreens/SiteAssignScreen/siteAssignMainScreen.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAssigningScreens/workerManagerAssignScreen/workerManagerAssignMainScreen.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class AdminAssignmentHomeScreen extends StatelessWidget {
  const AdminAssignmentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Assignments', style: AppTheme.bodyTitle(context)),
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
              Text('Manage Assignments', style: AppTheme.headingStyle(context)),
              const SizedBox(height: 6),
              Text(
                'Assign managers and workers for approval routing.',
                style: AppTheme.bodycontentStyle(
                  context,
                ).copyWith(color: Theme.of(context).hintColor),
              ),

              const SizedBox(height: 24),

              /// 🔹 GRID ACTIONS (NO ODD SPACE)
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.95,
                  children: [
                    _AssignmentGridCard(
                      icon: Icons.account_tree_outlined,
                      title: 'Manager → Site',
                      subtitle: 'Assign sites to managers',
                      color: scheme.primary,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ManagerSiteAssignmentScreen(),
                          ),
                        );
                      },
                    ),

                    _AssignmentGridCard(
                      icon: Icons.groups_outlined,
                      title: 'Worker → Manager',
                      subtitle: 'Assign workers to managers',
                      color: Colors.green,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                const WorkerManagerAssignmentScreen(),
                          ),
                        );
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

class _AssignmentGridCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _AssignmentGridCard({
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

              /// TEXTS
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
                      color: Theme.of(context).hintColor,
                      fontSize: 12,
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
