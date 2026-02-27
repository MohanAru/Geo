import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/models/teams_screen/teams_screen_model.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

@RoutePage()
class TeamScreen extends ConsumerStatefulWidget {
  const TeamScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends ConsumerState<TeamScreen> {
  @override
  Widget build(BuildContext context) {
    final teamList = ref.watch(teamProvider);

    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "TEAM",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),

        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemCount: teamList.length,
                itemBuilder: (context, index) {
                  final member = teamList[index];
                  return _buildTeamCard(member);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamCard(TeamMember member) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.center, // centers the whole row
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(width: screenUtils.width(context) * 0.06),
              Expanded(
                child: Container(
                  width: screenUtils.width(context) * 0.12,
                  height: 56,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Palette.teamIconColor2,
                        Palette.teamIconColor2,

                        Palette.teamIconColor1,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 4,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    member.name[0],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Palette.blackColor,
                    ),
                    // style: const TextStyle(
                    //   fontSize: 22,
                    //   fontWeight: FontWeight.bold,
                    //   color: Colors.black,
                    // ),
                  ),
                ),
              ),

              UIHelper.horizontalSpaceSmall(),
              // Online indicator + "In"
              Container(
                //  width: screenUtils.width(context)*0.08,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 5,
                      backgroundColor: Palette.greenColor,
                    ),
                    UIHelper.horizontalSpaceExtraSmall(),
                    const Text(
                      "In",
                      style: TextStyle(
                        color: Palette.activeHeadingBlack1,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Text(
            member.name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: Palette.yellowColor1,
              // fontSize: 12,
            ),
            // style: const TextStyle(
            //   color:Palette.yellowColor1,
            //   fontWeight: FontWeight.bold,
            // ),
          ),
          const SizedBox(height: 4),
          Text(
            member.role,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Palette.blackColor,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Employee ID : ${member.employeeId}",
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Palette.blackColor,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
