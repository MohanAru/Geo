import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/providers/shared_preference/shared_preference_provider.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
// import 'package:geolocationpro/view/router/router.dart';
// import 'package:geolocationpro/view/router/router_path.gr.dart';
import 'package:lottie/lottie.dart';

@RoutePage()
class SplashScreen extends StatefulHookConsumerWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _showAnimation = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _showAnimation = true;
      });
    });

    Timer(const Duration(seconds: 5), () async {
      final token = ref.read(sharedUtilityProvider).getToken();

      if (token.isEmpty) {
        // context.router.replaceNamed(RouterPath.onboardingScreens);
        context.router.replace(OnboardingRoutes());
      } else {
        context.router.replace(UserHomeRoute());
      }

      // context.router.push(OnboardingRoutes());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      child: Stack(
        children: [
          Center(
            child: Container(
              height: screenUtils.height(context),
              width: screenUtils.width(context),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_showAnimation) // Show only after 1s
                    Padding(
                      padding: const EdgeInsets.all(0),
                      child: Lottie.asset(
                        'assets/images/splash_ani.json',
                        height: screenUtils.height(context) * 1,
                        width: screenUtils.width(context) * 1,
                        fit: BoxFit.contain,
                        repeat: false,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class SplashScreen extends StatefulHookConsumerWidget {
//   const SplashScreen({super.key});
//
//   @override
//   ConsumerState<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends ConsumerState<SplashScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   @override
//   void initState() {
//     super.initState();
//
//     Timer(const Duration(seconds: 3), () {
//       context.router.push(OnboardingRoutes());
//     });
//   }
//
//
//
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BackgroundScaffold(
//       child: Stack(
//         children: [
//
//           Center(
//             child: Container(
//               height: screenUtils.height(context),
//               width: screenUtils.width(context),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.all(12),
//                     child: Lottie.asset(
//                       'assets/images/splash_ani.json',
//                       height: screenUtils.height(context) * 0.3,
//                       width: screenUtils.width(context) * 0.7,
//                       fit: BoxFit.contain,
//                     ),
//                     // child: Image.asset(
//                     //   AssetPNGImages.appLogo,
//                     //   //  color: Palette.appColor,
//                     //   height: screenUtils.height(context) * 0.3,
//                     //   width: screenUtils.width(context) * 0.7,
//                     // ),
//                   ),
//
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
