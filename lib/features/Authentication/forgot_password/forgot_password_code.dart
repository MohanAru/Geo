// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter/widgets.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:geolocationpro/common/button.dart';
// import 'package:geolocationpro/common/custom_app_bar.dart';
// import 'package:geolocationpro/common/custom_background_image.dart';
// import 'package:geolocationpro/common/flutter_toast.dart';
// import 'package:geolocationpro/utils/color/color_code.dart';
// import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
// import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

// @RoutePage()
// class ForgotPasswordCode extends HookConsumerWidget {
//   const ForgotPasswordCode({super.key, this.email});

//   final String? email;

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // final focusNodes = List.generate(4, (_) => FocusNode());
//     // final controllers = List.generate(4, (_) => TextEditingController());
//     final controllers = List.generate(4, (_) => useTextEditingController());
//     final focusNodes = List.generate(4, (_) => useFocusNode());

//     void _onChanged(String value, int index) {
//       if (value.isNotEmpty && index < 3) {
//         focusNodes[index + 1].requestFocus();
//       } else if (value.isEmpty && index > 0) {
//         focusNodes[index - 1].requestFocus();
//       }
//     }

//     Widget buildOTPField(int index) {
//       return SizedBox(
//         width: 60,
//         child: TextField(
//           controller: controllers[index],
//           focusNode: focusNodes[index],
//           keyboardType: TextInputType.number,
//           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//           textAlign: TextAlign.center,
//           maxLength: 1,
//           style: Theme.of(
//             context,
//           ).textTheme.titleLarge?.copyWith(color: Palette.blackColor),
//           decoration: InputDecoration(
//             counterText: '',
//             border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8),
//               borderSide: BorderSide(color: Colors.black), // Active border
//             ),
//           ),
//           onChanged: (value) => _onChanged(value, index),
//           onTap: () =>
//               controllers[index].selection = TextSelection.fromPosition(
//                 TextPosition(offset: controllers[index].text.length),
//               ),
//         ),
//       );
//     }

//     return BackgroundScaffold(
//       appBar: CustomAppBar(
//         leftIcon: Icons.arrow_back,

//         // showBackButton: true,
//       ),
//       child: SafeArea(
//         child: BackgroundScaffold(
//           child: Padding(
//             padding: const EdgeInsets.only(left: 24, right: 24),

//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   SizedBox(height: screenUtils.height(context) * 0.15),

//                   RichText(
//                     text: TextSpan(
//                       text: 'Please enter the code we sent to ',
//                       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         fontSize: 24,
//                         color: Palette.greyColor,
//                       ),
//                       children: [
//                         TextSpan(
//                           text: "francisx@seyasoftech.com",
//                           style: Theme.of(context).textTheme.bodyMedium
//                               ?.copyWith(
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.blackColor,
//                               ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   UIHelper.verticalSpaceExtraLarge(),

//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: List.generate(4, buildOTPField),
//                   ),

//                   UIHelper.verticalSpaceExtraLarge(),

//                   ExpandedElevatedButtonNew(
//                     borderRadius: 10,
//                     btnName: 'Verify',
//                     onPressed: () {
//                       final otp = controllers.map((c) => c.text).join();
//                       if (otp.length == 4) {
//                         showCustomToast(
//                           context: context,
//                           message: 'OTP verified successfully',
//                           type: ToastType.success,
//                         );

//                         // context.router.pushNamed(
//                         //   RouterPath.forgotPaswordScreenNewPassword,
//                         // );
//                       } else {
//                         showCustomToast(
//                           context: context,
//                           message: 'Please enter full OTP',
//                           type: ToastType.error,
//                         );
//                       }
//                     },
//                   ),
//                   UIHelper.verticalSpaceLarge(),
//                   RichText(
//                     text: TextSpan(
//                       text: "Didn't get? ",
//                       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         fontSize: 16,
//                         color: Palette.greyColor,
//                       ),
//                       children: [
//                         TextSpan(
//                           text: "Send me a new email",
//                           style: Theme.of(context).textTheme.bodyMedium
//                               ?.copyWith(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                                 color: Palette.blackColor,
//                                 decoration: TextDecoration.underline,
//                                 decorationColor: Palette.blackColor,
//                               ),
//                           recognizer: TapGestureRecognizer()
//                             ..onTap = () {
//                               print("Resend email tapped");
//                             },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
