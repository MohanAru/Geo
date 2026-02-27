import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/appLogo.dart';
import 'package:geolocationpro/common/bodyTitle.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/common/services/text_form_field.dart';
import 'package:geolocationpro/features/Authentication/forgot_password/customWidgets/popPromtWidget.dart';
import 'package:geolocationpro/features/Authentication/forgot_password/customWidgets/supprotersModels/supportModels.dart';
import 'package:geolocationpro/features/Authentication/login/login_title_widget.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

@RoutePage()
class ForgotPaswordScreenNewPassword extends StatefulHookConsumerWidget {
  const ForgotPaswordScreenNewPassword({super.key});

  @override
  ForgotPaswordScreenNewPasswordState createState() =>
      ForgotPaswordScreenNewPasswordState();
}

class ForgotPaswordScreenNewPasswordState
    extends ConsumerState<ForgotPaswordScreenNewPassword> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController(
    text: "mohan.a@seyasoftech.com",
  );
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final passwordFocusNode = FocusNode();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      // appBar: CustomAppBar(
      //   leftIcon: Icons.arrow_back,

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
                  // SizedBox(
                  //   height: screenUtils.height(context) * 0.15,
                  // ),
                  UIHelper.verticalSpaceMedium(),

                  AppLogo(width: screenUtils.width(context) * .7),
                  UIHelper.verticalSpaceMedium(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoginTextHeadingWidget(
                        headingText: 'Set a New Password',
                        subHeadingText2: 'create a new password to continue..',
                      ),
                    ],
                  ),
                  UIHelper.verticalSpaceMedium(),

                  UIHelper.verticalSpaceExtraLarge(),

                  // HrmTextFormfield(
                  //   controller: emailController,
                  //   labelText: "francis.x@seyasoftech.com",
                  //   prefixWidget:  Icon(Icons.email_outlined, color: Palette.yellowColor,),
                  // ),
                  HrmTextFormfield(
                    controller: emailController,
                    readOnly: true,
                    enabled: false,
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
                  UIHelper.verticalSpaceMedium(),
                  BodyTile(title: "Password", showAsterisk: true),
                  HrmTextFormfield(
                    controller: passwordController,
                    labelText: "New password",
                    focusNode: passwordFocusNode,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    textFormfieldBorderRadius: 12,
                    prefixWidget: Icon(
                      Icons.lock_outline_rounded,
                      color: Palette.primary,
                    ),
                    onChanged: (value) {
                      ref.read(passwordValidatorProvider.notifier).state =
                          PasswordValidation.from(value);
                    },
                  ),
                  PasswordPopupHelper(focusNode: passwordFocusNode),

                  UIHelper.verticalSpaceMedium(),
                  BodyTile(title: "Confirm Password", showAsterisk: true),
                  HrmTextFormfield(
                    controller: confirmPasswordController,
                    labelText: "Confirm Password",
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    textFormfieldBorderRadius: 12,
                    // showAsterisk: true,
                    prefixWidget: Icon(
                      Icons.lock_outline_rounded,
                      color: Palette.primary,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validation: UIHelper.validateEmailOrMobile,
                  ),
                  UIHelper.verticalSpaceExtraLarge(),

                  ExpandedElevatedButtonNew(
                    borderRadius: 10,
                    btnName: 'Reset',
                    onPressed: () {
                      showCustomToast(
                        context: context,
                        message: 'Password Changed successfully',
                        type: ToastType.success,
                      );
                      context.router.push(LoginRoute());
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
