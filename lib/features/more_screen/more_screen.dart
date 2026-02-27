import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

class MoreScreen extends StatefulHookConsumerWidget {
  const MoreScreen({super.key});

  @override
  ConsumerState<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends ConsumerState<MoreScreen> {
  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,

        // leftIcon: Icons.arrow_back,
        title: "MORE",
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),

        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Tab Buttons
              Row(mainAxisAlignment: MainAxisAlignment.start, children: [



                ],
              ),

              buildLeaveCard(
                name: 'Reimbursement Request',
                image: assetSvgImgs.reimburesement_new_icon,
                onTap: () {
                  print('kkkkk');
                  // context.router.pushNamed(
                  //   RouterPath.reimburesementRequestScreen,
                  // );
                  context.router.push((ReimburesementRequestRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),

              buildLeaveCard(
                name: 'Birthday Feed',
                image: assetSvgImgs.birthday,
                onTap: () {
                  // context.router.pushNamed(RouterPath.birthdayScreen);
                  context.router.push((BirthdayRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),

              buildLeaveCard(
                name: 'Tickets - Ticket Group',
                image: assetSvgImgs.ticket,
                onTap: () {
                  // context.router.pushNamed(RouterPath.ticketsScreen);
                  context.router.push((TicketsRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),

              buildLeaveCard(
                name: 'Holidays',
                image: assetSvgImgs.holiday,
                onTap: () {
                  // context.router.pushNamed(RouterPath.holidayScreen);
                  context.router.push((HolidaysRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),

              buildLeaveCard(
                name: 'Announcement',
                image: assetSvgImgs.announcement,
                onTap: () {
                  // context.router.pushNamed(RouterPath.announcementScreen);
                  context.router.push((AnnouncementRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),
              buildLeaveCard(
                name: 'Team',
                image: assetSvgImgs.team,
                onTap: () {
                  // context.router.pushNamed(RouterPath.teamScreen);
                  context.router.push((TeamRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),
              buildLeaveCard(
                name: 'Salary Advance',
                image: assetSvgImgs.salary_advance,
                onTap: () {
                  // context.router.pushNamed(RouterPath.salaryAdvanceScreen);
                  context.router.push((SalaryAdvanceRoute()));
                },
              ),
              UIHelper.verticalSpaceSmall(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLeaveCard({
    required String name,
    required String image,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: -15, sigmaY: -15),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  // Colors.white60,
                  // Colors.white10
                  Color(0xFFF8F3F8).withOpacity(0.02),
                  Color(0xFF999999).withOpacity(0.02),
                  // Colors.white.withOpacity(0.02),
                  // Colors.white.withOpacity(0.10),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              backgroundBlendMode: BlendMode.screen,
              border: Border.all(
                color: Color(0xFFF3F3F3),
                //  color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 100,
                  spreadRadius: -30,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36),
              child: Row(
                children: [
                  SizedBox(
                    height: screenUtils.height(context) * 0.135,
                    width: screenUtils.width(context) * 0.15,
                    child: CircleAvatar(
                      backgroundColor: Palette.greyColor.withOpacity(0.07),
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: SvgPicture.asset(
                          image,
                          height: screenUtils.height(context) * 0.035,
                          width: screenUtils.width(context) * 0.05,
                        ),
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpaceMedium(),
                  Expanded(
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontSize: 16, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Widget buildLeaveCard({
//   required String name,
//   required String image,
//   required VoidCallback onTap,
// }) {
//   return  GestureDetector(
//     onTap: onTap,
//     child: ClipRRect(
//       borderRadius: BorderRadius.circular(20),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: -80, sigmaY: -80),
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(20),
//             gradient: LinearGradient(
//               colors: [
//                 Color(0xFFF8F3F8).withOpacity(0.3),
//                 Color(0xFF999999).withOpacity(0.3),
//                 // Colors.white.withOpacity(0.02),
//                 // Colors.white.withOpacity(0.10),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.topRight,
//             ),
//             border: Border.all(
//               color: Color(0xFFF3F3F3),
//               //  color: Colors.white.withOpacity(0.3),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 blurRadius: 20,
//                 offset: Offset(0, 4),
//               ),
//             ],
//           ),
//           child: SizedBox(
//             height: screenUtils.height(context) * 0.15,
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 36),
//               child: Row(
//                 children: [
//                   SizedBox(
//                     height: screenUtils.height(context) * 0.135,
//                     width: screenUtils.width(context) * 0.15,
//                     child: CircleAvatar(
//                       backgroundColor: Palette.greyColor.withOpacity(0.07),
//                       child: FittedBox(
//                         fit: BoxFit.contain,
//                         child: SvgPicture.asset(
//                           image,
//                           height: screenUtils.height(context) * 0.035,
//                           width: screenUtils.width(context) * 0.05,
//                         ),
//                       ),
//                     ),
//                   ),
//                   UIHelper.horizontalSpaceMedium(),
//                   Expanded(
//                     child: Text(
//                       name,
//                       style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                         fontSize: 16,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
