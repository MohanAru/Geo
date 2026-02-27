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
import 'package:geolocationpro/common/text_form_field.dart';
import 'package:geolocationpro/features/Authentication/login/cutomWidgets/biometricAuthProvider.dart';
import 'package:geolocationpro/features/Authentication/login/login_title_widget.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

class LoginScreenBody extends HookConsumerWidget {
  const LoginScreenBody({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.otpController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController otpController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _isObscured = useState(true);
    final isOtpLogin = useState(false); //🔁 Toggle between Password / OTP
    final isOtpSent = useState(false);
    final isBiometricAvailable = useState(false);
    final lastBackPressTime = useState<DateTime?>(null);

    // Run once when screen loads
    useEffect(() {
      BiometricService.canUseBiometrics().then((value) {
        isBiometricAvailable.value = value;
      });
      return null;
    }, []);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        // 🔁 If OTP mode → switch to password instead of exiting
        if (isOtpLogin.value) {
          isOtpLogin.value = false;
          isOtpSent.value = false;
          otpController.clear();
          passwordController.clear();

          (
            context: context,
            message: "Switched to Password Login",
            type: ToastType.info,
          );
          return;
        }

        // 🕒 Exit timer logic
        final currentTime = DateTime.now();

        if (lastBackPressTime.value == null ||
            currentTime.difference(lastBackPressTime.value!) >
                Duration(seconds: 2)) {
          lastBackPressTime.value = currentTime;
          showCustomToast(
            context: context,
            message: "Press back again to exit",
            type: ToastType.warning,
          );
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(
          //     content: Text("Press back again to exit"),
          //     duration: Duration(seconds: 2),
          //   ),
          // );
          return;
        }

        // 🚪 Close app after second back press
        SystemNavigator.pop();
      },
      child: BackgroundScaffold(
        overlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Palette.whiteColor,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
          systemNavigationBarDividerColor: Colors.transparent,
        ),
        child: Container(
          height: screenUtils.height(context),
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: MediaQuery.of(context).padding.top,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppLogo(width: screenUtils.width(context) * .7),
                  UIHelper.verticalSpaceMedium(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoginTextHeadingWidget(
                        headingText: 'Manage Smarter, Not Harder',
                        subHeadingText2: 'Experience seamless management.',
                      ),
                    ],
                  ),
                  UIHelper.verticalSpaceMedium(),
                  Text(
                    "Login",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: Palette.blackColor,
                    ),
                  ),
                  UIHelper.verticalSpaceLarge(),

                  // 🔘 Toggle Section
                  // Container(
                  //   decoration: BoxDecoration(
                  //     color: Colors.grey.shade200,
                  //     border:
                  //         Border.all(color: Colors.grey.shade400, width: .6),
                  //     borderRadius: BorderRadius.circular(10),
                  //   ),
                  //   padding: const EdgeInsets.all(4),
                  //   child: Row(
                  //     children: [
                  //       LoginToggleButton(
                  //         label: "Password",
                  //         selected: !isOtpLogin.value,
                  //         onTap: () => isOtpLogin.value = false,
                  //       ),
                  //       LoginToggleButton(
                  //         label: "OTP",
                  //         selected: isOtpLogin.value,
                  //         onTap: () => isOtpLogin.value = true,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  UIHelper.verticalSpaceLarge(),

                  // 📨 Common Email / Phone Field
                  BodyTile(
                    title: "Email ID / Mobile Number",
                    showAsterisk: true,
                  ),
                  HrmTextFormfield(
                    controller: emailController,
                    labelText: "Enter Email / Mobile Number",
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

                  // 🔐 Dynamic Field (Password or OTP)
                  if (!isOtpLogin.value) ...[
                    BodyTile(title: "Password", showAsterisk: true),
                    HrmTextFormfield(
                      controller: passwordController,
                      textFormfieldBorderRadius: 10,
                      // showAsterisk: true,
                      labelText: "Enter Password",
                      prefixWidget: Icon(Icons.lock, color: Palette.primary),
                      obsecureText: _isObscured.value,
                      maxLines: 1, // ✅ FIXED: force single line
                      // obscureText: _isObscured.value,
                      suffixWidget: IconButton(
                        icon: Icon(
                          _isObscured.value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Palette.primary,
                        ),
                        onPressed: () => _isObscured.value = !_isObscured.value,
                      ),
                      validation: UIHelper.validatePassword,
                    ),
                    UIHelper.verticalSpaceMedium(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Align(
                          alignment: Alignment.topLeft,
                          child: GestureDetector(
                            onTap: () {
                              // context.router
                              //     .pushNamed(RouterPath.forgotPasswordScreen);
                              isOtpLogin.value = !isOtpLogin.value;
                              isOtpSent.value = false;
                              otpController.clear();
                              passwordController.clear();
                            },
                            child: Text(
                              'Login with OTP',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                  ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: GestureDetector(
                            onTap: () {
                              // context.router.pushNamed(
                              //   // RouterPath.forgotPasswordScreen,
                              // );
                            },
                            child: Text(
                              'Forgot Password?',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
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
                          final validationError =
                              UIHelper.validateEmailOrMobile(userInput);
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
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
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
                  ],

                  UIHelper.verticalSpaceExtraLarge1(),

                  ExpandedElevatedButtonNew(
                    borderRadius: 10,
                    btnName: isOtpLogin.value ? 'Verify OTP' : 'Continue',
                    onPressed: () async {
                      if (isOtpLogin.value &&
                          formKey.currentState!.validate()) {
                        // Handle OTP verification
                        // showToast("OTP Verified Successfully");
                        showCustomToast(
                          context: context,
                          message: "OTP Verified /Login Successful",
                          type: ToastType.success,
                        );
                        context.router.push(DashBoardRoute());
                      } else {
                        // Handle Password Login
                        if (formKey.currentState!.validate()) {
                          showCustomToast(
                            context: context,
                            message: "Password Verified /Login Successful",
                            type: ToastType.success,
                          );
                          context.router.push(DashBoardRoute());
                        }
                      }
                    },
                  ),
                  UIHelper.verticalSpaceExtraLarge1(),
                  //Here Bio metric Trigger icon and text button comes
                  // 👇 Biometric login button appears only when supported
                  if (isBiometricAvailable.value) ...[
                    UIHelper.verticalSpaceMedium(),
                    GestureDetector(
                      onTap: () async {
                        final result =
                            await BiometricService.authenticateUser();

                        if (result == AuthResult.success) {
                          showCustomToast(
                            context: context,
                            message: "Biometric authentication successful",
                            type: ToastType.success,
                          );
                          context.router.push(DashBoardRoute());
                        } else if (result == AuthResult.cancelled) {
                          showCustomToast(
                            context: context,
                            message: "Authentication cancelled",
                            type: ToastType.info,
                          );
                        } else {
                          showCustomToast(
                            context: context,
                            message: "Authentication failed. Try again",
                            type: ToastType.error,
                          );
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.fingerprint,
                            size: 28,
                            color: Palette.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Login With Fingerprint",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: Palette.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
