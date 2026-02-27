import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/providers/shared_preference/shared_preference_provider.dart';
import 'package:geolocationpro/routes/router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/providers/api_helpers.dart';
import 'package:geolocationpro/common/providers/dio_provider.dart';
import 'package:geolocationpro/constants/api_constants.dart';
import 'package:geolocationpro/models/login_screen/login_screen_request.dart';
import 'package:geolocationpro/providers/home_screen/home_provider.dart';
import 'package:geolocationpro/providers/home_screen/pop_scope_state_provider.dart';
import 'package:geolocationpro/providers/login_screen/verify_login_response.dart';
import 'package:geolocationpro/providers/shared_preference/shared_preference_provider.dart';

final verifyLoginFutureProvider =
    FutureProvider.family<bool, VerifyLoginParameters>((ref, parameters) async {
      try {
        final requestBody = parameters.verifyLoginApiBody.toJson();
        print('the login request ${requestBody.toString()}');
        print('lllll');

        final authApiHelper = ref.read(authApiHelperProvider);
        final res = await authApiHelper
            // final res = await ref.read(apiHelperProvider('mcq-auth-service'))
            .post(apiConstants.login, requestBody);

        if (res.statusCode == 200) {
          final verifyLoginResponse = VerifyLoginResponse.fromJson(res.data);

          ref
              .read(sharedUtilityProvider)
              .setToken(token: verifyLoginResponse.token ?? '');
          ref
              .read(sharedUtilityProvider)
              .setUserType(value: verifyLoginResponse.userType);

          ref
              .read(sharedUtilityProvider)
              .setTenantId(value: verifyLoginResponse.tenantId);

          final tenantId = ref.read(sharedUtilityProvider).getTenantId();
          final userType = ref.read(sharedUtilityProvider).getUserType();
          final token = ref.read(sharedUtilityProvider).getToken();

          print('values comes in the login');
          print('Tenid -${tenantId}');
          print('userType -${userType}');
          print('Token -${token}');

          // ref
          //       .read(homeProvider.notifier)
          //       .state = 0;
          //   ref
          //       .read(popScopeStateProvider
          //       .notifier)
          //       .state = 0;

          showCustomToast(
            context: parameters.context,
            message: 'Successfuly Logged In',
            type: ToastType.success,
          );
          // parameters.context.router.pushNamed(RouterPath.userHomeScreen);

          return true;
        } else if (res.statusCode == 400) {
          print('inside 400 ${parameters.verifyLoginApiBody.email}');
          final message = res.data['message'];
          if (message == "Error: Already logged in on another device.") {
          } else if (res.statusCode == 400) {
            if (message == "Error: User not found.") {
              print('Email ID Not Registered');
            } else if (message == "Error: Invalid email or password.") {
              print('Invalid password');
            }
          } else {
            showCustomToast(
              context: parameters.context,
              message: 'Something Went Wrong',
              type: ToastType.error,
            );
          }
          return false;
        } else {
          final message = res.data['message'];
          if (message == "Error: User not found.") {
            showCustomToast(
              context: parameters.context,
              message: 'Email ID Not Registered',
              type: ToastType.error,
            );
          } else {
            showCustomToast(
              context: parameters.context,
              message: 'Something Went Wrong',
              type: ToastType.error,
            );
          }

          return false;
        }
      } catch (e, st) {
        print("❌ Error before entering post(): $e");
        print("Stacktrace: $st");
        rethrow;
      }
    });

class VerifyLoginParameters {
  final VerifyLoginRequest verifyLoginApiBody;
  final BuildContext context;
  VerifyLoginParameters({
    required this.verifyLoginApiBody,
    required this.context,
  });
}
