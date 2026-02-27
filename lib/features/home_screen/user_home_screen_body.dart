import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/common/punch_button%20copy.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ManagaerScreens/managerMainScreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/userRole.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/adminMainScreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/homeMainScreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/workersScreen/workersHomeMainScree.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/punch_button.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/providers/home_screen/punch_status_notifier.dart';
import 'package:geolocationpro/features/home_screen/components/timer_icon.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:intl/intl.dart';
import 'package:visibility_detector/visibility_detector.dart';

class UserHomeScreenBody extends StatefulHookConsumerWidget {
  const UserHomeScreenBody({super.key});

  @override
  UserHomeScreenBodyState createState() => UserHomeScreenBodyState();
}

class UserHomeScreenBodyState extends ConsumerState<UserHomeScreenBody>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  late AnimationController _controller;
  late Animation<double> _animation;

  final List<FlSpot> allSpots = const [
    FlSpot(10, 8),
    FlSpot(11, 8.5),
    FlSpot(12, 8),
    FlSpot(13, 9),
    FlSpot(14, 8.5),
    FlSpot(15, 9),
  ];
  Widget _error(Object e) {
    return Center(
      child: Text("Error: $e", style: const TextStyle(color: Colors.red)),
    );
  }

  Widget _unknownRole() {
    return const Center(
      child: Text("Unsupported role", style: TextStyle(fontSize: 16)),
    );
  }

  Widget _buildByRole(UserRole role, WidgetRef ref) {
    switch (role) {
      case UserRole.admin:
        return ref
            .watch(siteEngineerHomeProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _error(e),
              data: (data) => AdminHomeScreen(data: data),
            );

      case UserRole.manager:
        return ref
            .watch(managerProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _error(e),
              data: (data) => ManagerMainHomeScreen(data: data),
            );
      case UserRole.worker:
        return ref
            .watch(workerHomeProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _error(e),
              data: (data) => WorkersMainHomeScreen(data: data),
            );
      default:
        return _unknownRole();
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    // Auto scroll every 3 seconds
    Future.delayed(Duration.zero, () {
      Timer.periodic(const Duration(seconds: 3), (timer) {
        if (_pageController.hasClients) {
          _currentPage++;
          if (_currentPage >= holidays.length) {
            _currentPage = 0;
          }
          _pageController.animateToPage(
            _currentPage,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      });
    });
  }

  final PageController _pageController = PageController();
  int _currentPage = 0;

  // sample list of holidays
  final List<Map<String, String>> holidays = [
    {
      "title": "Vinayagar Chathurthi",
      "date": "27-08-2025",
      "image": "assets/images/holiday1.svg",
    },
    {
      "title": "Diwali",
      "date": "20-10-2025",
      "image": "assets/images/holiday3.svg",
    },
    {
      "title": "Christmas",
      "date": "25-12-2025",
      "image": "assets/images/holiday4.svg",
    },
    {
      "title": "Ram Navami",
      "date": "12-06-2025",
      "image": "assets/images/holiday2.svg",
    },
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<FlSpot> _getAnimatedSpots(double t) {
    final spots = <FlSpot>[];
    final cutoff = t * (allSpots.length - 1);

    for (int i = 0; i < cutoff.floor(); i++) {
      spots.add(allSpots[i]);
    }

    // Add an interpolated point between last shown and next
    if (cutoff < allSpots.length - 1) {
      final start = allSpots[cutoff.floor()];
      final end = allSpots[cutoff.floor() + 1];
      final localT = cutoff - cutoff.floor();

      spots.add(
        FlSpot(
          start.x + (end.x - start.x) * localT,
          start.y + (end.y - start.y) * localT,
        ),
      );
    } else {
      spots.add(allSpots.last);
    }

    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final punchStatus = ref.watch(punchStatusProvider);
    final role = ref.watch(selectedUserRoleProvider);
    final elapsed = punchStatus.elapsed;
    final String formattedTime = [
      elapsed.inHours.toString().padLeft(2, '0'),
      (elapsed.inMinutes % 60).toString().padLeft(2, '0'),
      (elapsed.inSeconds % 60).toString().padLeft(2, '0'),
    ].join(':');

    final String formattedDate = DateFormat(
      'MMMM dd, yyyy - EEEE',
    ).format(DateTime.now());

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(AssetPNGImages.profileIcon),
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mohan',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                        ),
                        Text(
                          'Good Morning',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.greyColor,
                                fontWeight: FontWeight.w300,
                                fontSize: 12,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Row(
                  children: [
                    Icon(Icons.search, color: Palette.blackColor, size: 30),
                    SizedBox(width: 12),
                    Icon(
                      Icons.notifications_none,
                      color: Palette.blackColor,
                      size: 30,
                    ),
                  ],
                ),
              ],
            ),
            UIHelper.verticalSpaceLarge(),
            // const SizedBox(height: 32),
            _buildByRole(role, ref),
            // UIHelper.verticalSpaceLarge(),
            // Clock
            // Center(
            //   child: Text(
            //     formattedTime,
            //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            //       color: Palette.blackColor,
            //       fontWeight: FontWeight.bold,
            //       fontSize: 32,
            //     ),
            //   ),
            // ),
            // UIHelper.verticalSpaceSmall(),

            // Center(
            //   child: Text(
            //     formattedDate,
            //     // style: const TextStyle(
            //     //   fontSize: 12,
            //     //   color: Palette.greyColor,
            //     //   fontFamily: 'RethinkSans'
            //     //
            //     // ),
            //     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            //       color: Palette.greyColor,
            //       fontSize: 12,
            //     ),
            //   ),
            // ),
            // UIHelper.verticalSpaceLarge(),

            // Center(
            //   child: PunchInButton(
            //     isPressed: _isPressed,
            //     onPressedChanged: (val) {
            //       print("Pressed State: $val");
            //       setState(() {
            //         _isPressed = val;
            //       });
            //     },
            //   ),
            // ),
            // UIHelper.verticalSpaceLarge(),
            // Consumer(
            //   builder: (context, ref, _) {
            //     final punchStatus = ref.watch(punchStatusProvider);
            //     final formatter = DateFormat('hh:mm a'); // 12-hour format

            //     final punchIn = punchStatus.punchInTime != null
            //         ? formatter.format(punchStatus.punchInTime!)
            //         : "00:00";

            //     final punchOut = punchStatus.punchOutTime != null
            //         ? formatter.format(punchStatus.punchOutTime!)
            //         : "00:00";

            //     final total = punchStatus.elapsed;

            //     String totalTime =
            //         "${total.inHours.toString().padLeft(2, '0')}:${(total.inMinutes % 60).toString().padLeft(2, '0')}";

            //     return Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         // TimerIconWidget(
            //         //   image: assetSvgImgs.time1,
            //         //   time: punchIn,
            //         //   description: "Punch In",
            //         // ),
            //         TimerIconWidget(
            //           image: assetSvgImgs.time1,
            //           time: punchStatus.firstPunchInTime != null
            //               ? DateFormat(
            //                   'hh:mm a',
            //                 ).format(punchStatus.firstPunchInTime!)
            //               : "00:00",
            //           description: "Punch In",
            //         ),

            //         TimerIconWidget(
            //           image: assetSvgImgs.time2,
            //           time: punchOut,
            //           description: "Punch Out",
            //         ),
            //         TimerIconWidget(
            //           image: assetSvgImgs.time3,
            //           time: totalTime,
            //           description: "Total Hours",
            //         ),
            //       ],
            //     );
            //   },
            // ),
            // UIHelper.verticalSpaceLarge(),

            // Card(
            //   elevation: 2,
            //   child: Padding(
            //     padding: const EdgeInsets.only(
            //       top: 24,
            //       left: 12,
            //       bottom: 12,
            //       right: 12,
            //     ),
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.center,
            //       children: [
            //         Text(
            //           "Weekly Chart",
            //           style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            //             color: Palette.blackColor,
            //             fontWeight: FontWeight.bold,
            //           ),
            //         ),
            //         UIHelper.verticalSpaceMedium(),

            //         // VisibilityDetector(
            //         //   key: const Key("Weekly Chart"),
            //         //   onVisibilityChanged: (visibilityInfo) {
            //         //     final visiblePercentage =
            //         //         visibilityInfo.visibleFraction * 100;

            //         //     if (visiblePercentage > 50) {
            //         //       // 👇 restart animation every time chart comes into view
            //         //       if (!_controller.isAnimating) {
            //         //         _controller.reset();
            //         //         _controller.forward();
            //         //       }
            //         //     }
            //         //   },
            //         //   child: SizedBox(
            //         //     height: screenUtils.height(context) * 0.2,
            //         //     child: AnimatedBuilder(
            //         //       animation: _animation,
            //         //       builder: (context, _) {
            //         //         final animatedSpots = _getAnimatedSpots(
            //         //           _animation.value,
            //         //         );

            //         //         return LineChart(
            //         //           LineChartData(
            //         //             gridData: FlGridData(show: false),
            //         //             titlesData: FlTitlesData(
            //         //               leftTitles: AxisTitles(
            //         //                 sideTitles: SideTitles(
            //         //                   showTitles: true,
            //         //                   interval: 2,
            //         //                   reservedSize: 30,
            //         //                   getTitlesWidget: (value, meta) {
            //         //                     if (value % 2 == 0) {
            //         //                       return Text(
            //         //                         value.toInt().toString(),
            //         //                         style: const TextStyle(
            //         //                           fontSize: 12,
            //         //                         ),
            //         //                       );
            //         //                     }
            //         //                     return const SizedBox.shrink();
            //         //                   },
            //         //                 ),
            //         //               ),
            //         //               rightTitles: AxisTitles(
            //         //                 sideTitles: SideTitles(showTitles: false),
            //         //               ),
            //         //               topTitles: AxisTitles(
            //         //                 sideTitles: SideTitles(showTitles: false),
            //         //               ),
            //         //               bottomTitles: AxisTitles(
            //         //                 sideTitles: SideTitles(
            //         //                   showTitles: true,
            //         //                   interval: 1,
            //         //                   getTitlesWidget: (value, meta) {
            //         //                     const days = [
            //         //                       'Mon',
            //         //                       'Tue',
            //         //                       'Wed',
            //         //                       'Thu',
            //         //                       'Fri',
            //         //                       'Sat',
            //         //                     ];
            //         //                     if (value >= 10 && value <= 15) {
            //         //                       return Text(
            //         //                         days[value.toInt() - 10],
            //         //                         style: const TextStyle(
            //         //                           fontSize: 12,
            //         //                           color: Palette.blackColor,
            //         //                         ),
            //         //                       );
            //         //                     }
            //         //                     return const SizedBox.shrink();
            //         //                   },
            //         //                 ),
            //         //               ),
            //         //             ),
            //         //             borderData: FlBorderData(
            //         //               show: true,
            //         //               border: const Border(
            //         //                 left: BorderSide(
            //         //                   color: Colors.black,
            //         //                   width: 1,
            //         //                 ),
            //         //                 bottom: BorderSide(
            //         //                   color: Colors.black,
            //         //                   width: 1,
            //         //                 ),
            //         //                 right: BorderSide.none,
            //         //                 top: BorderSide.none,
            //         //               ),
            //         //             ),
            //         //             lineBarsData: [
            //         //               LineChartBarData(
            //         //                 spots: animatedSpots,
            //         //                 isCurved: true,
            //         //                 gradient: LinearGradient(
            //         //                   colors: [
            //         //                     Colors.blue.shade400,
            //         //                     Colors.blue.shade600,
            //         //                   ],
            //         //                 ),
            //         //                 barWidth: 3,
            //         //                 isStrokeCapRound: true,
            //         //                 dotData: FlDotData(show: true),
            //         //                 belowBarData: BarAreaData(
            //         //                   show: true,
            //         //                   gradient: LinearGradient(
            //         //                     begin: Alignment.topCenter,
            //         //                     end: Alignment.bottomCenter,
            //         //                     colors: [
            //         //                       Colors.blue.withOpacity(0.4),
            //         //                       Colors.blue.withOpacity(0.0),
            //         //                     ],
            //         //                   ),
            //         //                 ),
            //         //               ),
            //         //             ],
            //         //             minY: 0,
            //         //             maxY: 10,
            //         //             minX: 10,
            //         //             maxX: 15,
            //         //           ),
            //         //         );
            //         //       },
            //         //     ),
            //         //   ),
            //         // ),
            //       ],
            //     ),
            //   ),
            // ),
            UIHelper.verticalSpaceMedium(),

            // GestureDetector(
            //   onTap: () {
            //     // context.router.pushNamed(RouterPath.holidayScreen);
            //     context.router.push((HolidaysRoute()));
            //   },
            //   child: Card(
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(12),
            //     ),
            //     elevation: 3,
            //     child: SizedBox(
            //       height: screenUtils.height(context) * 0.16,
            //       child: PageView.builder(
            //         controller: _pageController,
            //         itemCount: holidays.length,
            //         itemBuilder: (context, index) {
            //           final holiday = holidays[index];
            //           return Padding(
            //             padding: const EdgeInsets.symmetric(
            //               vertical: 12,
            //               horizontal: 12,
            //             ),
            //             child: Column(
            //               children: [
            //                 Row(
            //                   crossAxisAlignment: CrossAxisAlignment.start,
            //                   children: [
            //                     // left icon
            //                     Container(
            //                       decoration: BoxDecoration(
            //                         borderRadius: BorderRadius.circular(20),
            //                         color: Palette.yellowColor,
            //                         border: Border.all(
            //                           color: Palette.blackColor,
            //                           width: 0.2,
            //                         ),
            //                         boxShadow: const [
            //                           BoxShadow(
            //                             color: Colors.black12,
            //                             blurRadius: 6,
            //                             offset: Offset(0, 3),
            //                           ),
            //                         ],
            //                       ),
            //                       width: 40,
            //                       height: 40,
            //                       child: Padding(
            //                         padding: const EdgeInsets.all(6.0),
            //                         child: Image.asset(
            //                           AssetPNGImages.sun,
            //                           fit: BoxFit.contain,
            //                         ),
            //                       ),
            //                     ),
            //                     const SizedBox(width: 12),

            //                     // holiday details
            //                     Container(
            //                       height: screenUtils.height(context) * 0.06,
            //                       width: screenUtils.width(context) * 0.52,
            //                       child: Column(
            //                         crossAxisAlignment:
            //                             CrossAxisAlignment.start,
            //                         mainAxisAlignment: MainAxisAlignment.center,

            //                         children: [
            //                           Text(
            //                             "Upcoming Holidays",
            //                             style: Theme.of(context)
            //                                 .textTheme
            //                                 .bodyMedium
            //                                 ?.copyWith(
            //                                   color: Palette.blackColor,
            //                                   fontWeight: FontWeight.w700,
            //                                 ),
            //                           ),
            //                         ],
            //                       ),
            //                     ),

            //                     Container(
            //                       width: screenUtils.width(context) * 0.12,
            //                       height: screenUtils.height(context) * 0.08,
            //                       child: SvgPicture.asset(
            //                         holiday["image"]!,
            //                         fit: BoxFit.contain,
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //                 SizedBox(
            //                   child: Row(
            //                     crossAxisAlignment: CrossAxisAlignment.start,
            //                     mainAxisAlignment:
            //                         MainAxisAlignment.spaceBetween,
            //                     children: [
            //                       SizedBox(width: 40, height: 40),
            //                       Expanded(
            //                         child: Text(
            //                           holiday["title"]!,
            //                           style: Theme.of(context)
            //                               .textTheme
            //                               .bodyMedium
            //                               ?.copyWith(
            //                                 color: Palette.blackColor,
            //                                 fontWeight: FontWeight.w300,
            //                               ),
            //                         ),
            //                       ),
            //                       Text(
            //                         holiday["date"]!,
            //                         style: Theme.of(context)
            //                             .textTheme
            //                             .bodyMedium
            //                             ?.copyWith(
            //                               color: Palette.blackColor,
            //                               fontWeight: FontWeight.w300,
            //                             ),
            //                       ),
            //                     ],
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           );
            //         },
            //       ),
            //     ),
            //   ),
            // ),
            UIHelper.verticalSpaceMedium(),

            GestureDetector(
              onTap: () {
                // context.router.pushNamed(RouterPath.announcementScreen);
                context.router.push(AnnouncementRoute());
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                child: SizedBox(
                  height: screenUtils.height(context) * 0.12,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // left icon
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Palette.yellowColor,
                            border: Border.all(
                              color: Palette.blackColor,
                              width: 0.2,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          width: 40,
                          height: 40,
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: SvgPicture.asset(
                              assetSvgImgs.homescreenIcon1,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // holiday details
                        Container(
                          height: screenUtils.height(context) * 0.1,
                          width: screenUtils.width(context) * 0.52,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Text(
                                "Announcements",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              UIHelper.verticalSpaceSmall(),
                              Text(
                                "No Anouncements",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Palette.greyColor,
                                      fontWeight: FontWeight.w300,
                                    ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: screenUtils.width(context) * 0.12,
                          height: screenUtils.height(context) * 0.08,
                          child: SvgPicture.asset(
                            assetSvgImgs.announcementHome,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            UIHelper.verticalSpaceMedium(),

            GestureDetector(
              onTap: () {
                // context.router.pushNamed(RouterPath.birthdayScreen);
                context.router.push((BirthdayRoute()));
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3,
                child: SizedBox(
                  height: screenUtils.height(context) * 0.12,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // left icon
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Palette.yellowColor,
                            border: Border.all(
                              color: Palette.blackColor,
                              width: 0.2,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          width: 40,
                          height: 40,
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: SvgPicture.asset(
                              assetSvgImgs.homescreenIcon2,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // holiday details
                        Container(
                          height: screenUtils.height(context) * 0.1,
                          width: screenUtils.width(context) * 0.52,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Text(
                                "Birthday",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              UIHelper.verticalSpaceSmall(),
                              Text(
                                "No Birthday Today",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Palette.greyColor,
                                      fontWeight: FontWeight.w300,
                                    ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          width: screenUtils.width(context) * 0.12,
                          height: screenUtils.height(context) * 0.08,
                          child: SvgPicture.asset(
                            assetSvgImgs.birthday1,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
