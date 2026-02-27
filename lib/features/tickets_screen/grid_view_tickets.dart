import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/routes/router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';

@RoutePage()
class GridViewTicketScreen extends StatefulHookConsumerWidget {
  const GridViewTicketScreen({
    super.key,
    required this.ticketName,
    required this.tickets,
  });
  final String ticketName;
  final List<Map<String, String>> tickets;
  @override
  ConsumerState<GridViewTicketScreen> createState() =>
      _GridViewTicketScreenState();
}

class _GridViewTicketScreenState extends ConsumerState<GridViewTicketScreen> {
  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: widget.ticketName,
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Ticket List",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            UIHelper.verticalSpaceMedium(),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.tickets.length,
              itemBuilder: (context, index) {
                final ticket = widget.tickets[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ticketItem(
                    ticket["name"] ?? "",
                    ticket["from"] ?? "",
                    ticket["to"] ?? "",
                    ticket["assignee"] ?? "",
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _ticketItem(String name, String from, String to, String assignee) {
    return InkWell(
      onTap: () {
        context.router.push(ViewTicketsRoute());
      },
      child: Card(
        elevation: 2,

        child: Padding(
          padding: const EdgeInsets.all(12),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "From:",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          from,
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "To:",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          to,
                          style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpaceSmall(),
              Divider(),
              UIHelper.verticalSpaceSmall(),
              Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: Palette.blueColor,
                    child: Text(
                      assignee.isNotEmpty ? assignee[0].toUpperCase() : "?",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Palette.whiteColor,
                        fontSize: 12,
                      ),
                      // style: const TextStyle(
                      //     fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      assignee,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Palette.blackColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
