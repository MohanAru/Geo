import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});




final sharedUtilityProvider = Provider<SharedUtility>((ref) {
  final sharedPrefs = ref.read(sharedPreferencesProvider);
  return SharedUtility(sharedPreferences: sharedPrefs);
});

class SharedUtility {
  SharedUtility({
    required this.sharedPreferences,
  });

  String keyToken = "token";
  String id = "id";
  String email = "emailId";
  String userId = "userId";
  String fcmToken = "fcm_token";
  String userType = "user_type";
  String userName = "user_name";
  String tenantId = "tenantId";
  final SharedPreferences sharedPreferences;

  String getToken() {
    return sharedPreferences.getString(keyToken) ?? "";

  }

  void setToken({required String token}) {
    sharedPreferences.setString(keyToken, token);
  }

  void setUserType({required String value}) {
    sharedPreferences.setString(userType, value);
  }

  void setUserName({required String value}) {
    sharedPreferences.setString(userName, value);
  }

  String getId() {
    return sharedPreferences.getString(id) ?? "";
  }

  String getTenantId() {
    return sharedPreferences.getString(tenantId) ?? "";
  }

  String getEmail() {
    return sharedPreferences.getString(email) ?? "";
  }


  void setEmail({required String value}) {
    sharedPreferences.setString(email, value);
  }


  String getUserType() {
    return sharedPreferences.getString(userType) ?? "";
  }

  String getUserName() {
    return sharedPreferences.getString(userName) ?? "";
  }

  void setId({required String value}) {
    sharedPreferences.setString(id, value);
  }

  void setTenantId({required String value}) {
    sharedPreferences.setString(tenantId, value);
  }

  String getUserid() {
    return sharedPreferences.getString(userId) ?? "";
  }

  String getFCMToken() {
    return sharedPreferences.getString(fcmToken) ?? '';
  }

  void setUserid({required String value}) {
    sharedPreferences.setString(userId, value);
  }

  void setFCMToken({required String saveFCMTOKEN}) {
    sharedPreferences.setString(fcmToken, saveFCMTOKEN);
  }

  void clearData() {
    sharedPreferences.clear();
  }

  void clearSubscriberK() {
    sharedPreferences.remove(tenantId);
  }
}
