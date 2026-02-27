import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

@RoutePage()
class LeaveTrackerScreen extends StatefulHookConsumerWidget {
  const LeaveTrackerScreen({super.key});

  @override
  ConsumerState<LeaveTrackerScreen> createState() => _LeaveTrackerScreenState();
}

class _LeaveTrackerScreenState extends ConsumerState<LeaveTrackerScreen> {
  final List<Map<String, String>> leaveData = [
    {
      'type': 'Casual / Sick Leave',
      'days': '0.5',
      'date': '04-06-2025',
      'status': 'Approved',
    },
    {
      'type': 'Casual / Sick Leave',
      'days': '0.5',
      'date': '17-03-2025',
      'status': 'Cancelled',
    },
    {
      'type': 'Casual / Sick Leave',
      'days': '0.5',
      'date': '04-06-2025',
      'status': 'Approved',
    },
  ];

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "LEAVE TRACKER",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LeaveSummary',

                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 100,
                      height: 2,
                      color: Palette.yellowColor1,
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Palette.yellowColor1,
                    foregroundColor: Palette.blackColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    // context.router.pushNamed(RouterPath.leaveTrackerAddScreen);
                    context.router.push((LeaveTrackerRoute()));
                  },
                  icon: Icon(
                    Icons.add_circle_outline_rounded,
                    size: 18,
                    color: Palette.whiteColor,
                  ),
                  label: Text(
                    "Add",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Palette.whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpaceLarge(),

            Expanded(
              child: ListView.builder(
                itemCount: leaveData.length,
                itemBuilder: (context, index) {
                  final item = leaveData[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Palette.whiteColor,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item['type']}  - ${item['days']} Days',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                          // style: const TextStyle(
                          //   fontWeight: FontWeight.bold,
                          //   fontSize: 16,
                          // ),
                        ),
                        UIHelper.verticalSpaceExtraSmall(),
                        Text(
                          item['date']!,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontSize: 14,
                              ),
                        ),
                        UIHelper.verticalSpaceSmall(),
                        Text(
                          item['status']!,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: getStatusColor(item['status']!),

                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
