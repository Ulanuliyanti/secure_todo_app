import 'package:local_auth/local_auth.dart';
import 'package:flutter/foundation.dart';

class BiometricService {
  final _auth = LocalAuthentication();

  Future<bool> authenticate() async {
    if (kIsWeb) return true; // Chrome simulasi

    try {
      return await _auth.authenticate(
        localizedReason: 'Buka catatan rahasia',
        options: const AuthenticationOptions(
          biometricOnly: true,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}
