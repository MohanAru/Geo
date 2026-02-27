import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/Dashboard/indexes/AttendanceScreen/attendanceMain.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/homeMainScreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/ProfileScreen/profileMainScreen.dart';
import 'package:geolocationpro/features/home_screen/user_home_screen.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

final bottomNavProvider = StateProvider<int>((ref) => 0);

@RoutePage()
class DashBoardScreen extends ConsumerWidget {
  const DashBoardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavProvider);

    // Pages you want to show for each tab
    final pages = [
      UserHomeScreen(),
      const MapScreen(),
      const AttendanceScreen(),
    ];

    return BackgroundScaffold(
      child: Scaffold(
        backgroundColor: Colors.transparent,

        // Avoids page reload when switching tabs
        body: UserHomeScreen(),

        // bottomNavigationBar: BottomNavigationBar(
        //   backgroundColor: Palette.whiteColor,
        //   currentIndex: currentIndex,
        //   type: BottomNavigationBarType.fixed,
        //   onTap: (value) {
        //     ref.read(bottomNavProvider.notifier).state = value;
        //   },
        //   items: const [
        //     BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.access_time),
        //       label: "Attendance",
        //     ),
        //     BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        //   ],
        // ),
      ),
    );
  }
}
