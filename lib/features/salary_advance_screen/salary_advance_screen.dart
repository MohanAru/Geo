import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/underline_text_widget.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';

@RoutePage()
class SalaryAdvanceScreen extends StatefulHookConsumerWidget {
  const SalaryAdvanceScreen({super.key});

  @override
  ConsumerState<SalaryAdvanceScreen> createState() =>
      _SalaryAdvanceScreenState();
}

class _SalaryAdvanceScreenState extends ConsumerState<SalaryAdvanceScreen> {
  final List<Map<String, String>> salaryData = [
    {
      'dateOfRequest': '01-01-2025',
      'amount': '100000',
      'startMonth': '01-01-2025',
      'endMonth': '01-12-2025',
      'tenure': '12 Months',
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
        title: "SALARY ADVANCE",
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
                UnderlinedTitle(text: 'Advance Summary'),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Palette.yellowColor1,
                    foregroundColor: Palette.blackColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    print('in thesalary');
                    // context.router.pushNamed(RouterPath.addSalaryAdvanceScreen);
                    context.router.push((AddSalaryAdvanceRoute()));
                  },
                  icon: const Icon(
                    Icons.add_circle_outline_rounded,
                    size: 18,
                    color: Palette.whiteColor,
                  ),
                  label: Text(
                    "Add",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Palette.whiteColor),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpaceLarge(),

            Expanded(
              child: ListView.builder(
                itemCount: salaryData.length,
                itemBuilder: (context, index) {
                  final item = salaryData[index];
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Date of Request ',
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              item['dateOfRequest']!,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),

                        UIHelper.verticalSpaceMedium(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              "Amount",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              item['amount']!,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpaceMedium(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              "Starting Month",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              item['startMonth']!,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpaceMedium(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              "Ending Month",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              item['endMonth']!,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpaceMedium(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              "Tenure",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              item['tenure']!,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 14,
                                  ),
                            ),
                          ],
                        ),
                        UIHelper.verticalSpaceMedium(),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Text(
                              "Status",
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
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
                        UIHelper.verticalSpaceSmall(),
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
