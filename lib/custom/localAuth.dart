// ignore_for_file: file_names, depend_on_referenced_packages

import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';

class LocalAuthApi {
  static final _auth = LocalAuthentication();

  bool isCatch = false;

  Future<bool> hasBiometrics() async {
    try {
      return await _auth.canCheckBiometrics;
    } on PlatformException {
      return false;
    }
  }

  Future<List<BiometricType>> getAvailableBioMetrics() async {
    final availableBiometrics = await _auth.getAvailableBiometrics();
    return availableBiometrics;
  }

  Future<bool> authenticate() async {
    final isAvailable = await hasBiometrics();

    var availableBiometrics = await getAvailableBioMetrics();
    log("Available Biometrics are ${availableBiometrics.toString()}");
    if (!isAvailable) return false;

    try {
      return _auth.authenticate(
          localizedReason:
              "Place your finger in the scanner & hold it for five to ten seconds",
          authMessages: [
            const AndroidAuthMessages(
              biometricHint: "Validation",
            ),
          ],
          options: const AuthenticationOptions(
              biometricOnly: false, stickyAuth: true));
    } catch (e) {
      isCatch = true;
      rethrow;
    }
  }
}
