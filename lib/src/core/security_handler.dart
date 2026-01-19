/*
* Created by Connel Asikong on 16/01/2026
*
*/

import 'mavapay_config.dart';

class SecurityHandler {
  static void validateSecretKey(String? key, MavapayEnvironment env) {
    if (env == MavapayEnvironment.production && (key == null || key.isEmpty)) {
      throw SecurityException(
        "CRITICAL: Secret Key is required for production payouts. "
        "Ensure you are calling this from a secure environment.",
      );
    }
  }
}

class SecurityException implements Exception {
  final String message;
  SecurityException(this.message);
  @override
  String toString() => message;
}
