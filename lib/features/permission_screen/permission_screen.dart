import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';

@RoutePage()
class PermissionScreen extends StatefulHookConsumerWidget {
  const PermissionScreen({super.key});

  @override
  ConsumerState<PermissionScreen> createState() => _PermissionScreenState();
}

class _PermissionScreenState extends ConsumerState<PermissionScreen> {
  int selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "PERMISSION",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Column(
        children: [
          // Top Tab Buttons
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    buildTabButton("Permission Request", 0),
                    const SizedBox(width: 10),
                    buildTabButton("OD Request", 1),
                  ],
                ),
                ExpandedElevatedButtonNew(
                  borderRadius: 10,
                  btnName: 'Apply',
                  btnWidth: screenUtils.width(context) * 0.25,
                  btnHeight: screenUtils.height(context) * 0.05,
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),

                  onPressed: () {
                    if (selectedTabIndex == 0) {
                      // context.router.pushNamed(
                      //   RouterPath.applyPermissionScreen,
                      // );
                      context.router.push((ApplyPermissionRoute()));
                    } else {
                      // context.router.pushNamed(RouterPath.applyOnDutyScreen);
                      context.router.push((ApplyOnDutyRoute()));
                    }

                    //  context.router.pushNamed(RouterPath.userHomeScreen);
                  },
                ),
              ],
            ),
          ),

          // List View
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: 1, // Replace with actual data length
              itemBuilder: (context, index) {
                if (selectedTabIndex == 0) {
                  // Permission Request tab data
                  return buildLeaveCard(
                    type: "Casual / Sick Leave",
                    days: "0.5 Days",
                    date: "04-06-2025",
                    status: "Approved",
                  );
                } else {
                  // OD Request tab data
                  return buildLeaveCard(
                    type: "On Duty",
                    days: "1 Day",
                    date: "05-06-2025",
                    status: "Pending",
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTabButton(String title, int index) {
    final isSelected = selectedTabIndex == index;

    // Measure the text width
    final textPainter = TextPainter(
      text: TextSpan(
        text: title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          //    color: Palette.whiteColor,
          fontWeight: FontWeight.w500,
        ),
        // style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      maxLines: 1,
      textDirection: TextDirection.ltr,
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
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: isSelected ? Palette.blackColor : Palette.greyColor,
              fontWeight: FontWeight.w500,
            ),
            // style: TextStyle(
            //   fontWeight: FontWeight.w500,
            //   color: isSelected ? Colors.black : Colors.grey,
            // ),
          ),
          if (isSelected) const SizedBox(height: 4),
          if (isSelected)
            Container(
              height: 3,
              width: textPainter.width, // exact text width
              color: Palette.yellowColor,
            ),
        ],
      ),
    );
  }

  Widget buildLeaveCard({
    required String type,
    required String days,
    required String date,
    required String status,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$type  -  $days",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Palette.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            UIHelper.verticalSpaceExtraSmall(),
            Text(
              date,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Palette.blackColor),
            ),
            UIHelper.verticalSpaceExtraSmall(),

            Text(
              status,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Palette.greenColor),
            ),
          ],
        ),
      ),
    );
  }
}
