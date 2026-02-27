import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class TimerIconWidget extends StatelessWidget {
  const TimerIconWidget({
    super.key,
    required this.image,
    required this.time,
    required this.description,
  });

  final String image;
  final String time;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          image,
          fit: BoxFit.contain,
          height: screenUtils.height(context) * 0.03,
          width: screenUtils.width(context) * 0.05,
        ),
        UIHelper.verticalSpaceSmall(),
        Text(
          time,
          style: AppTheme.bodyTitle(context).copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Palette.whiteColor,
          ),
        ),
        Text(
          description,
          style: AppTheme.bodyTitle(context).copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w300,
            color: Palette.whiteColor,
          ),
        ),
      ],
    );
  }
}
