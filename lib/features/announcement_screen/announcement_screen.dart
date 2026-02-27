import 'dart:math';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/models/announcements_screen/announcments_screen_model.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

@RoutePage()
class AnnouncementScreen extends StatefulWidget {
  const AnnouncementScreen({super.key});

  @override
  State<AnnouncementScreen> createState() => _AnnouncementScreenState();
}

class _AnnouncementScreenState extends State<AnnouncementScreen> {
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<Announcement> holidays = [
    Announcement(
      title: 'Seya HRM',
      startDate: '05-03-2025',
      endDate: '31-12-2025',
      message:
          'From now on, Please use Seya HRM alongside zoho People. Please inform us if you find any improvements in application',
    ),
    Announcement(
      title: 'MCQ',
      startDate: '05-03-2025',
      endDate: '31-12-2025',
      message:
          'From now on, Please use Seya HRM alongside zoho People. Please inform us if you find any improvements in application',
    ),
  ];

  final Set<int> expandedCards = {};

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "ANNOUNCEMENTS",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Announcements",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Palette.activeHeadingBlack1,
                fontWeight: FontWeight.bold,
              ),
            ),
            UIHelper.verticalSpaceMedium(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: screenUtils.width(context) * 0.64,
                  height: screenUtils.height(context) * 0.065,
                  child: TextField(
                    controller: _searchController, // added controller

                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: "Search Announcements...",
                      //  prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        // Active border style
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Palette.blackColor),
                      ),
                    ),
                  ),
                ),
                ExpandedElevatedButtonNew(
                  borderRadius: 10,
                  btnName: 'Clear',
                  btnWidth: screenUtils.width(context) * 0.25,
                  btnHeight: screenUtils.height(context) * 0.065,
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.whiteColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  onPressed: () {
                    _searchController.clear(); // clear the text
                    setState(() {
                      searchQuery = ''; // reset search filter
                    });
                  },
                ),
              ],
            ),
            UIHelper.verticalSpaceMedium(),
            Expanded(
              child: ListView.builder(
                itemCount: holidays
                    .where(
                      (holiday) => holiday.title.toLowerCase().contains(
                        searchQuery.toLowerCase(),
                      ),
                    )
                    .length,
                itemBuilder: (context, index) {
                  final filteredHolidays = holidays
                      .where(
                        (holiday) => holiday.title.toLowerCase().contains(
                          searchQuery.toLowerCase(),
                        ),
                      )
                      .toList();

                  final holiday = filteredHolidays[index];
                  final isExpanded = expandedCards.contains(index);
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
                              Text(
                                holiday.title,
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    holiday.startDate,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Palette.greyColor),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        holiday.endDate,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: Palette.greyColor,
                                            ),
                                      ),
                                      const SizedBox(width: 8),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.message_outlined,
                                          color: Palette.greyColor,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            if (isExpanded) {
                                              expandedCards.remove(index);
                                            } else {
                                              expandedCards.add(index);
                                            }
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (isExpanded)
                        Card(
                          color: Palette.cardAnnouncementColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        holiday.title,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              color: Palette.blackColor,
                                              fontSize: 16,
                                            ),
                                      ),
                                      UIHelper.verticalSpaceExtraSmall(),
                                      Text(
                                        holiday.message,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: Palette.blackColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: Transform.rotate(
                                    angle: pi / 4,
                                    child: const Icon(
                                      Icons.add_circle_outline_rounded,
                                      color: Palette.greyColor,
                                    ),
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      expandedCards.remove(index);
                                    });
                                  },
                                ),
                                // IconButton(
                                //   icon: const Icon(Icons.add_circle_outline_rounded),
                                //   onPressed: () {
                                //     setState(() {
                                //       expandedCards.remove(index);
                                //     });
                                //   },
                                // ),
                              ],
                            ),
                          ),
                        ),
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
