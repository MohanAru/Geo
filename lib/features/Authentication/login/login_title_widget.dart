import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

class LoginTextHeadingWidget extends StatelessWidget {
  const LoginTextHeadingWidget({
    Key? key,
    required this.headingText,
    required this.subHeadingText2,
  }) : super(key: key);

  final String headingText;
  final String subHeadingText2;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              text: headingText,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Palette.blackColor,
              ),
            ),
          ),
          UIHelper.verticalSpaceLarge(),
          Text(
            subHeadingText2,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Palette.blackColor),
          ),
        ],
      ),
    );
  }
}
