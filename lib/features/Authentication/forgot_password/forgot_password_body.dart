import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/appLogo.dart';
import 'package:geolocationpro/common/bodyTitle.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/customOTPfield.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/common/services/text_form_field.dart';
import 'package:geolocationpro/features/Authentication/forgot_password/forgot_password_title_widget.dart';
import 'package:geolocationpro/features/Authentication/login/login_title_widget.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

class ForgotPasswordBody extends HookConsumerWidget {
  ForgotPasswordBody({
    super.key,
    required this.formKey,
    required this.emailController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final _isObscured = useState(true);
    final isOtpSent = useState(false);
    return BackgroundScaffold(
      overlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Palette.whiteColor,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
      // appBar: CustomAppBar(
      //   backgroundColor: Palette.whiteColor,
      //   leftIcon: Icons.arrow_back,
      //   onLeftIconPressed: () {
      //     context.router.pop();
      //   },

      //   // showBackButton: true,
      // ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  UIHelper.verticalSpaceMedium(),

                  AppLogo(width: screenUtils.width(context) * .7),
                  UIHelper.verticalSpaceMedium(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoginTextHeadingWidget(
                        headingText: 'Set a New Password',
                        subHeadingText2:
                            'Please set a new password to secure your \nWork Mate account.',
                      ),
                    ],
                  ),
                  UIHelper.verticalSpaceMedium(),
                  ForgotPasswordTitleWidget(
                    headingText: "Forgot Password?",
                    subHeadingText2: '',
                  ),
                  // UIHelper.verticalSpaceExtraLarge(),
                  // 📨 Common Email / Phone Field
                  BodyTile(
                    title: "Email ID / Mobile Number",
                    showAsterisk: true,
                  ),
                  HrmTextFormfield(
                    controller: emailController,
                    labelText: "Enter Email / Mobile Number",
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    textFormfieldBorderRadius: 12,
                    // showAsterisk: true,
                    prefixWidget: Icon(
                      Icons.email_outlined,
                      color: Palette.primary,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validation: UIHelper.validateEmailOrMobile,
                  ),

                  UIHelper.verticalSpaceLarge(),
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () async {
                        final userInput = emailController.text.trim();

                        // ✅ Check empty field first
                        if (userInput.isEmpty) {
                          showCustomToast(
                            context: context,
                            message: "Please enter Email / Phone first",
                            type: ToastType.info,
                          );
                          return;
                        }

                        // ✅ Validate input properly before sending OTP
                        final validationError = UIHelper.validateEmailOrMobile(
                          userInput,
                        );
                        if (validationError != null) {
                          showCustomToast(
                            context: context,
                            message: validationError,
                            type: ToastType.error,
                          );
                          return;
                        }

                        // ✅ If valid, proceed to send OTP
                        showCustomToast(
                          context: context,
                          message: "Sending OTP...",
                          type: ToastType.info,
                        );

                        await Future.delayed(const Duration(seconds: 1));

                        showCustomToast(
                          // ignore: use_build_context_synchronously
                          context: context,
                          message: "OTP sent successfully",
                          type: ToastType.success,
                        );

                        isOtpSent.value = true; // ✅ Enable OTP field now
                      },
                      child: Text(
                        isOtpSent.value ? 'Resend OTP' : 'Send OTP',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Palette.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  UIHelper.verticalSpaceMedium(),

                  BodyTile(title: "OTP"),

                  // ✅ Disable OTP field until OTP is sent
                  AbsorbPointer(
                    absorbing: !isOtpSent.value,
                    child: Opacity(
                      opacity: isOtpSent.value ? 1.0 : 0.4,
                      child: CustomPinInput(
                        controller: otpController,
                        obscure: false,
                        validator: (value) {
                          // Handle null or empty first
                          if (value == null || value.isEmpty) {
                            return "Please enter the 6-digit OTP";
                          }

                          // Then handle invalid length
                          if (value.length != 6) {
                            return "OTP must be exactly 6 digits";
                          }

                          return null; // ✅ No error
                        },
                        onCompleted: (pin) {
                          debugPrint('Entered PIN: $pin');
                        },
                      ),
                    ),
                  ),

                  UIHelper.verticalSpaceMedium(),
                  UIHelper.verticalSpaceLarge(),
                  ExpandedElevatedButtonNew(
                    borderRadius: 10,
                    btnName: 'Continue',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        showCustomToast(
                          context: context,
                          message: 'Check your email for a verification code',
                          type: ToastType.info,
                        );
                        // context.router.pushNamed(RouterPath.forgotPasswordCode);
                        // context.router.pushNamed(
                        //   RouterPath.forgotPaswordScreenNewPassword,
                        // );
                      } else {
                        // showCustomToast(
                        //   context: context,
                        //   message:
                        //       'Send the OTP clearly and check Mobile/Email',
                        //   type: ToastType.info,
                        // );
                      }
                    },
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
