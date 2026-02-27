import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title1;
  final String description;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title1,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: screenUtils.height(context) * 0.2),

              SizedBox(
                width: screenUtils.width(context) * 0.8,
                height: screenUtils.height(context) * 0.3,

                child: SvgPicture.asset(image, fit: BoxFit.contain),
              ),

              UIHelper.verticalSpaceMedium(),

              Text(
                title1,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Palette.blackColor,
                ),
              ),

              UIHelper.verticalSpaceMedium(),

              Text(
                description,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Palette.blackColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
