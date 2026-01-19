/*
* Created by Connel Asikong on 16/01/2026
*
*/

enum MavapayEnvironment { staging, production }

class MavapayConfig {
  late String publicKey;
  String? secretKey;
  late MavapayEnvironment environment;

  MavapayConfig({
    required this.publicKey,
    this.secretKey,
    this.environment = MavapayEnvironment.staging,
  });

  String get baseUrl => environment == MavapayEnvironment.production
      ? 'https://api.mavapay.co/api/v1'
      : 'https://staging.api.mavapay.co/api/v1';

  // Getter for headers ensuring security
  Map<String, String> get headers {
    return {
      'Authorization': 'Bearer ${secretKey ?? publicKey}',
      'Content-Type': 'application/json',
      'X-API-KEY': publicKey,
    };
  }
}
