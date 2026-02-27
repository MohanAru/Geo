import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/features/attendence_screen/monthly_tab.dart';
import 'package:geolocationpro/features/attendence_screen/weekly_tab.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:flutter/painting.dart' as painting;

@RoutePage()
class AttendanceScreen extends StatefulHookConsumerWidget {
  const AttendanceScreen({super.key});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  int selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "ATTENDANCE",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    buildTabButton("Weekly", 0),
                    const SizedBox(width: 10),
                    buildTabButton("Monthly", 1),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: selectedTabIndex == 0
                ? WeeklyAttendanceScreen()
                : MonthlyAttendanceScreen(),
          ),
        ],
      ),

      // Padding(
      //   padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      //   child: DefaultTabController(
      //     length: 2,
      //     child: Column(
      //       children: [
      //         Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             Align(
      //               alignment: Alignment.topLeft,
      //               child: TabBar(
      //                 isScrollable: true,
      //
      //                 labelColor: Palette.blackColor,
      //                 unselectedLabelColor: Palette.greyColor,
      //                 dividerColor: Colors.transparent,
      //                 indicatorColor: Colors.yellow,
      //                 indicatorSize: TabBarIndicatorSize.label,
      //                 indicatorPadding: const EdgeInsets.only(bottom: 12),
      //                 labelPadding: const EdgeInsets.only(right: 32),
      //                 tabs:  [
      //                   Tab(
      //                     child: Text(
      //                       "Weekly",
      //                       style:
      //                       Theme.of(context).textTheme.bodyLarge?.copyWith(
      //                           fontSize: 16,
      //                       ),
      //                     ),
      //                   ),
      //                   Tab(
      //                     child: Text(
      //                       "Monthly",
      //                       style:
      //                       Theme.of(context).textTheme.bodyLarge?.copyWith(
      //
      //                           fontSize: 16,
      //                       ),
      //                     ),
      //                   ),
      //                 ],
      //               ),
      //             ),
      //
      //           ],
      //         ),
      //         const SizedBox(height: 12), // optional: space between tabs and content
      //         Expanded(
      //           child: TabBarView(
      //
      //             children: [
      //               WeeklyAttendanceScreen(),
      //                MonthlyAttendanceScreen(),
      //             ],
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // )
    );
  }

  Widget buildTabButton(String title, int index) {
    final isSelected = selectedTabIndex == index;

    final textPainter = TextPainter(
      text: TextSpan(
        text: title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Palette.blackColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      maxLines: 1,
      textDirection: painting.TextDirection.ltr,

      //  textDirection: TextDirection.ltr,
    )..layout();

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTabIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isSelected ? Palette.blackColor : Palette.greyColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            // TextStyle(
            //   fontWeight: FontWeight.w500,
            //   color: isSelected ? Colors.black : Colors.grey,
            // ),
          ),
          if (isSelected) const SizedBox(height: 4),
          if (isSelected)
            Container(
              height: 3,
              width: textPainter.width,
              color: Palette.yellowColor,
            ),
        ],
      ),
    );
  }
}
