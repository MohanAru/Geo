import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/features/Dashboard/indexes/ProfileScreen/profileMainScreen.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

@RoutePage()
class ServiceBodyScreen extends StatefulHookConsumerWidget {
  const ServiceBodyScreen({super.key});

  @override
  ConsumerState<ServiceBodyScreen> createState() => _ServiceBodyScreenState();
}

class _ServiceBodyScreenState extends ConsumerState<ServiceBodyScreen> {
  // final List<Map<String, dynamic>> menuItems = [
  //   {'icon': Icons.calendar_today, 'label': 'Leave Tracker'},
  //   {'icon': Icons.timer, 'label': 'Time Tracker'},
  //   {'icon': Icons.fact_check, 'label': 'Attendance'},
  //   {'icon': Icons.folder_copy, 'label': 'Projects'},
  //   {'icon': Icons.lock_clock, 'label': 'Permission'},
  //   {'icon': Icons.article, 'label': 'HR Letter'},
  // ];

  final List<Map<String, dynamic>> menuItems = [
    {'image': assetSvgImgs.leave_tracker, 'label': 'Map', 'route': MapScreen()},
    {
      'image': assetSvgImgs.leave_tracker,
      'label': 'Leave Tracker',
      'route': LeaveTrackerRoute(),
    },
    {
      'image': assetSvgImgs.tracker,
      'label': 'Time Tracker',
      'route': TimeTrackerRoute(),
    },
    {
      'image': assetSvgImgs.service_attenance,
      'label': 'Attendance',
      'route': AttendanceRoute(),
    },
    {
      'image': assetSvgImgs.project,
      'label': 'Projects',
      'route': ProjectsRoute(),
    },
    {
      'image': assetSvgImgs.service_permission,
      'label': 'Permission',
      'route': PermissionRoute(),
    },
    {
      'image': assetSvgImgs.hr_letter,
      'label': 'HR Letter',
      'route': HrLetterRoute(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.whiteColor,

        //  leftIcon: Icons.arrow_back,
        title: "SERVICES",

        // showBackButton: true,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];

            return GestureDetector(
              onTap: () {
                if (item['label'] != 'Map') {
                  context.router.push(item['route']);
                } else {
                  // Navigat(MapScreen());
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MapScreen()),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFFFFF), Color(0xFFFFF4D4)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(4, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        item['image'],
                        width: 36,
                        height: 36,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['label'],
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: Palette.blackColor,
                          // fontSize: 12,
                        ),
                        // style: const TextStyle(
                        //   fontSize: 13,
                        //   fontWeight: FontWeight.w500,
                        //   color: Colors.black87,
                        // ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
