/*
* Created by Connel Asikong on 16/01/2026
*
*/

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mavapay_client/src/core/mavapay_config.dart';
import 'package:mavapay_client/src/models/payout_enquiry.dart';

class PayoutService {
  final MavapayConfig config;

  PayoutService(this.config);

  Future<PayoutResponse> initiate(PayoutRequest req) async {
    final url = Uri.parse('${config.baseUrl}/payouts');

    try {
      final res = await http.post(
        url,
        headers: config.headers,
        body: jsonEncode(req.toJson()),
      );

      return PayoutResponse.fromJson(jsonDecode(res.body));
    } catch (e) {
      return PayoutResponse(status: false, message: "Connection Error: $e");
    }
  }
}
