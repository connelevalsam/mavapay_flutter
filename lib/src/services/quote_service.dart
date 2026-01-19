/*
* Created by Connel Asikong on 16/01/2026
*
*/

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mavapay_client/src/core/api_endpoints.dart';
import 'package:mavapay_client/src/core/mavapay_config.dart';
import 'package:mavapay_client/src/models/quote.dart';

class QuoteService {
  final MavapayConfig config;

  QuoteService(this.config);

  Future<QuoteResponse> createQuote(QuoteRequest request) async {
    final url = Uri.parse(ApiEndpoints.createQuote);

    try {
      final response = await http.post(
        url,
        headers: config.headers,
        body: jsonEncode(request.toJson()),
      );
      final data = jsonDecode(response.body);
      return QuoteResponse.fromJson(data);
    } catch (e) {
      return QuoteResponse(status: "error", message: e.toString());
    }
  }
}
