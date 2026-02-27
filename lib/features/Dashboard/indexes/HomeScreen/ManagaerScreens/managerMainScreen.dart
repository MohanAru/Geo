import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/widgets/saved_locations_horizontal_list.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/techinicanModelClass.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/widgets/attendanceStatuscard.dart';
import 'package:geolocationpro/features/ManagerActionScreens/ManagerActionScreens/ManagerSItesWorkersScreens/managerFetchScreen.dart';
import 'package:geolocationpro/features/WorkerBasedScreens/ManagerWorkersFetchScreen/workersFetchMainScreen.dart';
import 'package:geolocationpro/providers/saved_locations_provider.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class ManagerMainHomeScreen extends StatelessWidget {
  final Technician data;

  const ManagerMainHomeScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔹 HEADER
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Hello, ${data.user.role}',
              style: AppTheme.headingStyle(context).copyWith(fontSize: 22),
            ),
            // Icon(
            //   Icons.notifications_none,
            //   size: 28,
            //   color: Colors.grey.shade600,
            // ),
          ],
        ),

        const SizedBox(height: 8),
        const Divider(),

        /// 🔹 ATTENDANCE CARD
        AttendanceCard(attendance: data.attendance),

        const SizedBox(height: 20),

        /// 🔹 SUMMARY GRID
        const _TechnicianSummarySection(),

        const SizedBox(height: 28),

        /// 🔹 ACTIONS
        // const _TechnicianActions(),
        const SizedBox(height: 20),
      ],
    );
  }
}

////////////////////////////////////////////////////////////////
/// SUMMARY SECTION (ODD GRID FIX APPLIED)
////////////////////////////////////////////////////////////////

class _TechnicianSummarySection extends ConsumerWidget {
  const _TechnicianSummarySection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedLocations = ref.watch(savedLocationsProvider);

    final items = [
      _SummaryItem(
        title: 'Sites',
        value: '12',
        icon: Icons.location_city,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => Scaffold(
                appBar: AppBar(
                  title: Text("Sites", style: AppTheme.bodyTitle(context)),
                ),
                body: SavedLocationsHorizontalList(locations: savedLocations),
              ),
            ),
          );
        },
      ),
      _SummaryItem(
        title: 'Managers',
        value: '5',
        icon: Icons.supervisor_account,
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const ManagerHomeScreen()));
        },
      ),
      _SummaryItem(
        title: 'Workers',
        value: '86',
        icon: Icons.groups,
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const MyWorkersScreen()));
        },
      ),
    ];

    final gridCount = items.length.isOdd ? items.length - 1 : items.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Overview', style: AppTheme.headingStyle(context)),
        const SizedBox(height: 12),

        /// 🔹 GRID (PAIRED)
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: gridCount,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
          ),
          itemBuilder: (_, index) {
            final item = items[index];
            return InkWell(
              onTap: item.onTap,
              child: _SummaryCard(
                title: item.title,
                value: item.value,
                icon: item.icon,
              ),
            );
          },
        ),

        /// 🔹 FULL-WIDTH LAST CARD (IF ODD)
        if (items.length.isOdd) ...[
          const SizedBox(height: 12),
          InkWell(
            onTap: items.last.onTap,
            child: SizedBox(
              width: double.infinity,
              height: 110,
              child: _SummaryCard(
                title: items.last.title,
                value: items.last.value,
                icon: items.last.icon,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

////////////////////////////////////////////////////////////////
/// ACTIONS SECTION
////////////////////////////////////////////////////////////////

class _TechnicianActions extends StatelessWidget {
  const _TechnicianActions();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Actions', style: AppTheme.headingStyle(context)),
        const SizedBox(height: 12),

        _ActionTile(
          title: 'Reports',
          icon: Icons.bar_chart,
          onTap: () {
            // Future
          },
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;

  const _ActionTile({required this.title, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.white,
        elevation: 1.5,
        shadowColor: Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Row(
              children: [
                Container(
                  height: 46,
                  width: 46,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    size: 22,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: AppTheme.bodyTitle(
                      context,
                    ).copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.grey.shade400,
                  size: 26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////////
/// SUMMARY CARD
////////////////////////////////////////////////////////////////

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
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28),
          const Spacer(),
          Text(value, style: AppTheme.headingStyle(context)),
          Text(title, style: AppTheme.bodycontentStyle(context)),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////////
/// SUPPORTING MODEL
////////////////////////////////////////////////////////////////

class _SummaryItem {
  final String title;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  _SummaryItem({
    required this.title,
    required this.value,
    required this.icon,
    required this.onTap,
  });
}
