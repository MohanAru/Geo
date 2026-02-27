import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/punch_button.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/models/announcements_screen/announcments_screen_model.dart';
import 'package:geolocationpro/models/brithday_screen/birthday_screen.dart';
import 'package:geolocationpro/providers/home_screen/punch_status_notifier.dart';
import 'package:geolocationpro/features/home_screen/components/timer_icon.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:intl/intl.dart';

@RoutePage()
class BirthdayScreen extends StatefulHookConsumerWidget {
  const BirthdayScreen({super.key});

  @override
  BirthdayScreenState createState() => BirthdayScreenState();
}

class BirthdayScreenState extends ConsumerState<BirthdayScreen> {
  final List<Birthday> birthday = [
    Birthday(
      title: 'Seya HRM',
      date: '05-03-2025',
      name: 'Francis',
      empId: 'SS107',
    ),
    Birthday(title: 'MCQ', date: '05-03-2025', name: 'Test', empId: 'SS108'),
  ];

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "BIRTHDAY",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Birthday Feed",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Palette.activeHeadingBlack1,
                fontWeight: FontWeight.bold,
              ),
            ),
            UIHelper.verticalSpaceMedium(),

            Expanded(
              child: ListView.builder(
                itemCount: birthday.length,

                itemBuilder: (context, index) {
                  final birth = birthday[index];
                  return Column(
                    children: [
                      Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: screenUtils.width(context) * 0.3,
                                    child: SvgPicture.asset(
                                      assetSvgImgs.birthday_balloons,
                                      fit: BoxFit.contain,
                                      height: screenUtils.height(context) * 0.1,
                                      width: screenUtils.width(context) * 0.2,
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      child: Container(
                                        //   width: screenUtils.width(context)*0.6,
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    birth.title,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: Palette
                                                              .blackColor,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    birth.date,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: Palette
                                                              .blackColor,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            UIHelper.verticalSpaceMedium(),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,

                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    birth.empId,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: Palette
                                                              .blackColor,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                        ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    birth.name,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: Palette
                                                              .blackColor,
                                                          fontWeight:
                                                              FontWeight.w300,
                                                        ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      UIHelper.verticalSpaceSmall(),
                    ],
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
