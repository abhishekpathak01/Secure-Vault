// ignore_for_file: avoid_print

class BiometricService {
  static final BiometricService _instance = BiometricService._internal();
  factory BiometricService() => _instance;
  BiometricService._internal();

  /// Check if biometric authentication is available on the device.
  /// In production, use the `local_auth` package:
  ///   final auth = LocalAuthentication();
  ///   return await auth.canCheckBiometrics;
  Future<bool> isBiometricAvailable() async {
    // Stub — integrate local_auth package for real biometrics
    return false;
  }

  /// Authenticate using biometrics (fingerprint / Face ID).
  /// In production:
  ///   return await auth.authenticate(
  ///     localizedReason: 'Unlock Secure Vault',
  ///     options: const AuthenticationOptions(biometricOnly: true),
  ///   );
  Future<bool> authenticate() async {
    // Stub — integrate local_auth package for real biometrics
    print('Biometric auth stub called');
    return false;
  }

  /// Returns a list of enrolled biometric types.
  Future<List<String>> getAvailableBiometrics() async {
    // Stub — returns empty list until local_auth is integrated
    return [];
  }
}
