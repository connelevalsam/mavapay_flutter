/*
* Created by Connel Asikong on 16/01/2026
*
*/

library mavapay_client;

import 'package:mavapay_client/src/core/mavapay_config.dart';
import 'package:mavapay_client/src/services/quote_service.dart';
import 'package:mavapay_client/src/services/verification_service.dart';

export 'src/core/mavapay_config.dart';
export 'src/models/bank.dart';
export 'src/models/quote.dart';
export 'src/models/verification_response.dart';

class MavapayClient {
  final MavapayConfig config;
  late final VerificationService verification;
  late final QuoteService quote;

  MavapayClient(this.config) {
    verification = VerificationService(config);
    quote = QuoteService(config);
  }
}
