import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/features/onboarding_screens/onboading_page.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router_path.gr.dart';

@RoutePage()
class OnboardingScreens extends StatefulHookConsumerWidget {
  const OnboardingScreens({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OnboardingScreensState();
}

class _OnboardingScreensState extends ConsumerState<OnboardingScreens> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Widget> _pages = [
    OnboardingPage(
      image: assetSvgImgs.onBoarding1,
      title1: 'Smart HR for modern teams',
      description:
          'Automate tasks, stay compliant, and focus on what really matters your people. ',
    ),
    OnboardingPage(
      image: assetSvgImgs.onBoarding2,
      title1: 'Smarter Leave Management',
      description:
          'Stay organized and up-to-date with real-time leave tracking.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      child: Column(
        children: [
          SizedBox(
            height: screenUtils.height(context) * 0.73,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemBuilder: (context, index) {
                return _pages[index];
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (_currentPage == 0) {
                _pageController.animateToPage(
                  1,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                context.router.replace(LoginRoute());
                //  context.router.push((LoginRoute()));
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Palette.yellowColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 12),
            ),
            child: Text(
              _currentPage == 0 ? 'Skip' : 'Get Started',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Palette.whiteColor,
                fontWeight: FontWeight.bold,
              ),
              // style: const TextStyle(
              //   fontWeight: FontWeight.bold,
              //   color: Colors.white,
              // ),
            ),
          ),

          UIHelper.verticalSpaceMedium(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: i == _currentPage ? 8 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: i == _currentPage
                      ? Palette.yellowColor
                      : Palette.greyColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
