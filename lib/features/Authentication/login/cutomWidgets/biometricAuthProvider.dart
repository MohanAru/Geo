import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

enum AuthResult { success, cancelled, failed }

class BiometricService {
  static final _auth = LocalAuthentication();

  /// ✅ Check if the device supports any kind of authentication
  static Future<bool> canUseBiometrics() async {
    try {
      final isSupported = await _auth.isDeviceSupported();
      final canCheck = await _auth.canCheckBiometrics;
      final available = await _auth.getAvailableBiometrics();

      print(
        '[BiometricService] Supported: $isSupported, CanCheck: $canCheck, Available: $available',
      );

      return
          //  true;
          isSupported && (canCheck || available.isNotEmpty);
    } catch (e) {
      print('[BiometricService] ⚠️ Error checking biometrics: $e');
      return false;
    }
  }

  /// ✅ Authenticate with strict priority:
  /// 1️⃣ Face ID → 2️⃣ Fingerprint → 3️⃣ Device PIN/password
  static Future<AuthResult> authenticateUser() async {
    try {
      final canAuth =
          await _auth.isDeviceSupported() || await _auth.canCheckBiometrics;

      if (!canAuth) {
        print('[BiometricService] ❌ Device does not support biometrics/PIN');
        return AuthResult.failed;
      }

      final availableBiometrics = await _auth.getAvailableBiometrics();
      print('[BiometricService] 🔍 Available: $availableBiometrics');

      bool didAuthenticate = false;

      // ✅ 1️⃣ Try Face ID
      if (availableBiometrics.contains(BiometricType.face)) {
        print('[BiometricService] 🧠 Trying Face ID...');
        didAuthenticate = await _auth.authenticate(
          localizedReason: 'Use Face ID to unlock the app',
          options: const AuthenticationOptions(
            biometricOnly: true,
            stickyAuth: false,
            useErrorDialogs: true,
          ),
        );
      }

      // ✅ 2️⃣ If Face ID not available or failed, try Fingerprint
      if (!didAuthenticate &&
          availableBiometrics.contains(BiometricType.fingerprint)) {
        print('[BiometricService] 👉 Trying Fingerprint...');
        didAuthenticate = await _auth.authenticate(
          localizedReason: 'Use your fingerprint to unlock the app',
          options: const AuthenticationOptions(
            biometricOnly: true,
            stickyAuth: false,
            useErrorDialogs: true,
          ),
        );
      }

      // ✅ 3️⃣ If both unavailable or failed, fallback to PIN/Password
      if (!didAuthenticate) {
        print('[BiometricService] 🔑 Trying PIN/password fallback...');
        didAuthenticate = await _auth.authenticate(
          localizedReason: 'Use your device PIN or password to unlock the app',
          options: const AuthenticationOptions(
            biometricOnly: false, // allow PIN/password
            stickyAuth: false,
            useErrorDialogs: true,
          ),
        );
      }

      if (didAuthenticate) {
        print('[BiometricService] ✅ Authentication successful');
        return AuthResult.success;
      } else {
        print('[BiometricService] ❌ Authentication cancelled or failed');
        return AuthResult.cancelled;
      }
    } on PlatformException catch (e) {
      print(
          '[BiometricService] ⚠️ PlatformException: ${e.code} - ${e.message}');
      if (['UserCanceled', 'AppCanceled', 'SystemCanceled'].contains(e.code)) {
        return AuthResult.cancelled;
      }
      return AuthResult.failed;
    } catch (e) {
      print('[BiometricService] ❌ Unknown error: $e');
      return AuthResult.failed;
    }
  }
}
