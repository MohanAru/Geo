import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/models/holidays/holidays_screen_model.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

@RoutePage()
class HolidaysScreen extends StatefulWidget {
  const HolidaysScreen({super.key});

  @override
  State<HolidaysScreen> createState() => _HolidaysScreenState();
}

class _HolidaysScreenState extends State<HolidaysScreen> {
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<Holiday> holidays = [
    Holiday(title: 'Tamil New Year', date: '14-04-2025'),
    Holiday(title: 'Labour’s day', date: '01-05-2025'),
    Holiday(title: 'Independence Day', date: '15-08-2025'),
    Holiday(title: 'Vinayagar Chathurthi', date: '27-08-2025'),
    Holiday(title: 'Saraswathi Pooja / Ayudha Pooja', date: '01-10-2025'),
    Holiday(title: 'Vijaya Dasami / Gandhi Jayanthi', date: '02-10-2025'),
  ];

  final Set<int> expandedCards = {};

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "HOLIDAYS",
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
              "Holidays",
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
                      hintText: "Search by Holidays Name",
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
            UIHelper.verticalSpaceExtraLarge(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SizedBox(
                      width: screenUtils.width(context) * 0.7,
                      child: Text(
                        "Holiday",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Palette.blackColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        // style: const TextStyle(
                        //     fontSize: 16,
                        //     fontWeight: FontWeight.bold
                        // ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: screenUtils.width(context) * 0.2,
                    child: Text(
                      "Date",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      // style: const TextStyle(
                      //     fontSize: 16,
                      //     fontWeight: FontWeight.bold
                      //
                      // ),
                    ),
                  ),
                ],
              ),
            ),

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
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    width: screenUtils.width(context) * 0.7,
                                    child: Text(
                                      holiday.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: Palette.blackColor,
                                            fontSize: 12,
                                          ),
                                      // style: const TextStyle(
                                      //   fontSize: 12,
                                      // ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: screenUtils.width(context) * 0.2,
                                  child: Text(
                                    holiday.date,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Palette.blackColor,
                                          fontSize: 12,
                                        ),
                                    // style: const TextStyle(
                                    //   fontSize: 12,
                                    // ),
                                  ),
                                ),
                              ],
                            ),
                          ],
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
