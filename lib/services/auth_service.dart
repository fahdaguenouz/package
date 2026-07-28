import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';

class AuthService {
  static final LocalAuthentication _auth = LocalAuthentication();

  static Future<bool> authenticate(String localizedReason) async {
    try {
      // Check biometrics availability first
      final List<BiometricType> availableBiometrics = await _auth.getAvailableBiometrics();
      final bool canAuthenticateWithBiometrics = availableBiometrics.isNotEmpty;
      
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await _auth.isDeviceSupported();

      if (!canAuthenticate) {
        return false;
      }

      return await _auth.authenticate(
        localizedReason: localizedReason,
        biometricOnly: false,
        persistAcrossBackgrounding: true,
      );
    } on PlatformException catch (e) {
      print('Error during authentication: \$e');
      return false;
    }
  }
}
