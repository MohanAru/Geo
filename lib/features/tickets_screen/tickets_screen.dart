import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/routes/router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';
// import 'package:geolocationpro/view/router/router_path.gr.dart';

@RoutePage()
class TicketsScreen extends StatefulHookConsumerWidget {
  const TicketsScreen({super.key});

  @override
  ConsumerState<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends ConsumerState<TicketsScreen> {
  Map<String, bool> expandedSections = {
    "Open": false,
    "In-Progress": false,
    "Clarification": false,
    "Completed": false,
  };
  bool isGridView = false;
  String priority = "High";

  @override
  Widget build(BuildContext context) {
    final sections = [
      _buildTicketSection(
        title: "Open",
        color: Palette.redColor,
        tickets: [
          _ticketItem(
            "Bugs Fixing",
            "17 Aug 2025",
            "17 Aug 2025",
            "Prabhudharan",
          ),
        ],
        ticketData: [
          {
            "name": "Bugs Fixing",
            "from": "17 Aug 2025",
            "to": "17 Aug 2025",
            "assignee": "Prabhudharan",
          },
        ],
        isGridView: isGridView,
      ),
      _buildTicketSection(
        title: "In-Progress",
        color: Palette.blueColor,
        tickets: [
          _ticketItem("UI Update", "15 Aug 2025", "18 Aug 2025", "Karthik"),
        ],
        ticketData: [
          {
            "name": "UI Update",
            "from": "15 Aug 2025",
            "to": "18 Aug 2025",
            "assignee": "Karthik",
          },
        ],
        isGridView: isGridView,
      ),
      _buildTicketSection(
        title: "Clarification",
        color: Palette.yellowColor,
        tickets: [
          _ticketItem("API Issue", "16 Aug 2025", "17 Aug 2025", "Vignesh"),
          _ticketItem("API Issue", "16 Aug 2025", "17 Aug 2025", "Vignesh"),
        ],
        ticketData: [
          {
            "name": "API Issue",
            "from": "16 Aug 2025",
            "to": "17 Aug 2025",
            "assignee": "Vignesh",
          },

          {
            "name": "API Issue",
            "from": "16 Aug 2025",
            "to": "17 Aug 2025",
            "assignee": "Vignesh",
          },
        ],
        isGridView: isGridView,
      ),
      _buildTicketSection(
        title: "Completed",
        color: Palette.greenColor,
        tickets: [
          _ticketItem("Testing Done", "12 Aug 2025", "14 Aug 2025", "Arun"),
        ],
        ticketData: [
          {
            "name": "Testing Done",
            "from": "12 Aug 2025",
            "to": "4 Aug 2025",
            "assignee": "Arun",
          },
        ],
        isGridView: isGridView,
      ),
    ];

    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "TICKETS",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),

        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        child: Text(
                          'Ticket List',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,

                    children: [
                      Container(
                        width: 40,
                        height: 40,

                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          borderRadius: BorderRadius.circular(6),
                          color: isGridView == false
                              ? Palette.lightYellowColor
                              : Colors.transparent,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.list_rounded,
                            color: isGridView == false
                                ? Palette.blackColor
                                : Palette.blackColor,
                          ),
                          onPressed: () {
                            setState(() {
                              isGridView = false;
                            });

                            //    context.router.pushNamed(RouterPath.timeSheetFilterScreen);
                          },
                        ),
                      ),
                      UIHelper.horizontalSpaceSmall(),

                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          borderRadius: BorderRadius.circular(6),
                          color: isGridView == true
                              ? Palette.lightYellowColor
                              : Colors.transparent,
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.grid_view_rounded,
                            color: isGridView == true
                                ? Palette.blackColor
                                : Palette.blackColor,
                          ),
                          onPressed: () {
                            setState(() {
                              isGridView = true;

                              expandedSections = {
                                "Open": false,
                                "In-Progress": false,
                                "Clarification": false,
                                "Completed": false,
                              };
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              UIHelper.verticalSpaceMedium(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ticketSummaryCard("New Ticket", "0 / 1"),
                  _ticketSummaryCard("Completed Ticket", "0 / 1"),
                ],
              ),
              UIHelper.verticalSpaceMedium(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ticketSummaryCard("In Progress Ticket", "0 / 1"),
                  _ticketSummaryCard("In Clarification", "0 / 1"),
                ],
              ),

              UIHelper.verticalSpaceLarge(),

              /// Priority Selection
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _priorityOption("High"),
                  UIHelper.horizontalSpaceMedium(),
                  _priorityOption("Medium"),
                  UIHelper.horizontalSpaceMedium(),
                  _priorityOption("Low"),
                ],
              ),
              UIHelper.verticalSpaceLarge(),

              isGridView
                  ? MasonryGridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      itemCount: sections.length,
                      itemBuilder: (context, index) {
                        return sections[index];
                      },
                    )
                  : Column(
                      children: [
                        for (final section in sections) ...[
                          section,
                          UIHelper.verticalSpaceMedium(),
                        ],
                      ],
                    ),

              //
              // _buildTicketSection(
              //   title: "Open",
              //   color: Palette.redColor,
              //   tickets: [
              //     _ticketItem("Bugs Fixing", "17 Aug 2025", "17 Aug 2025", "Prabhudharan"),
              //   ],
              // ),
              // UIHelper.verticalSpaceMedium(),
              //
              // _buildTicketSection(
              //   title: "In-Progress",
              //   color: Palette.blueColor,
              //   tickets: [
              //     _ticketItem("UI Update", "15 Aug 2025", "18 Aug 2025", "Karthik"),
              //   ],
              // ),
              // UIHelper.verticalSpaceMedium(),
              //
              // _buildTicketSection(
              //   title: "Clarification",
              //   color: Palette.yellowColor,
              //   tickets: [
              //     _ticketItem("API Issue", "16 Aug 2025", "17 Aug 2025", "Vignesh"),
              //     _ticketItem("API Issue", "16 Aug 2025", "17 Aug 2025", "Vignesh"),
              //
              //   ],
              // ),
              // UIHelper.verticalSpaceMedium(),
              //
              // _buildTicketSection(
              //   title: "Completed",
              //   color: Palette.greenColor,
              //   tickets: [
              //     _ticketItem("Testing Done", "12 Aug 2025", "14 Aug 2025", "Arun"),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _ticketSummaryCard(String title, String count) {
    return Container(
      height: screenUtils.height(context) * 0.13,
      width: screenUtils.width(context) * .4,
      decoration: BoxDecoration(
        color: Palette.ticketCardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 1),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.contain,
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Palette.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          UIHelper.verticalSpaceSmall(),
          FittedBox(
            fit: BoxFit.contain,
            child: Text(
              count,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Palette.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Priority Option (Radio style)
  Widget _priorityOption(String label) {
    return InkWell(
      onTap: () {
        setState(() {
          priority = label;
        });
      },
      child: Row(
        children: [
          Icon(
            priority == label
                ? Icons.radio_button_checked
                : Icons.radio_button_unchecked,
            color: priority == label ? Palette.redColor : Palette.blackColor,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Palette.blackColor,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketSection({
    required String title,
    required Color color,
    required List<Widget> tickets,
    required bool isGridView,
    required List<Map<String, String>> ticketData,
  }) {
    bool isExpanded = expandedSections[title] ?? false;

    return Column(
      children: [
        InkWell(
          onTap: () {
            if (isGridView) {
              context.router.push(
                GridViewTicketRoute(ticketName: title, tickets: ticketData),
              );
            } else {
              // 👇 Expand/collapse in list mode
              setState(() {
                expandedSections[title] = !isExpanded;
              });
            }
          },
          child: Card(
            elevation: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              height: 80, // fixed height for grid
              child: Row(
                children: [
                  Icon(
                    isExpanded && !isGridView
                        ? Icons.adjust_rounded
                        : Icons.radio_button_unchecked,
                    color: color,
                  ),
                  UIHelper.horizontalSpaceSmall(),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (isExpanded) ...tickets,
      ],
    );
  }

  Widget _ticketItem(String name, String from, String to, String assignee) {
    return InkWell(
      onTap: () {
        context.router.push(ViewTicketsRoute());
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Palette.whiteColor,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Palette.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Container(
                  width: screenUtils.width(context) * 0.35,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "From: ",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Palette.blackColor,
                          fontWeight: FontWeight.w700,

                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "$from",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Palette.blackColor,
                          fontWeight: FontWeight.w300,

                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: screenUtils.width(context) * 0.35,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "To:",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Palette.blackColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "$to",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Palette.blackColor,
                          fontWeight: FontWeight.w300,

                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Text("From: $from"),
                // Text("To: $to"),
              ],
            ),
            UIHelper.verticalSpaceSmall(),
            Divider(),
            UIHelper.verticalSpaceSmall(),
            Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: Palette.blueColor,
                  child: Text(
                    assignee.isNotEmpty ? assignee[0].toUpperCase() : "?",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Palette.whiteColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    // style: const TextStyle(
                    //   fontSize: 12,
                    //   fontWeight: FontWeight.bold,
                    //   color: Colors.white,
                    // ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  assignee,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Palette.blackColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
