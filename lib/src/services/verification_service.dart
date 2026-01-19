import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:mavapay_client/src/core/mavapay_config.dart';
import 'package:mavapay_client/src/models/bank.dart';
import 'package:mavapay_client/src/models/verification_response.dart';

class VerificationService {
  final MavapayConfig config;

  VerificationService(this.config);

  Future<List<Bank>> getBanks() async {
    final url = Uri.parse('${config.baseUrl}/bank/bankcode?country=NG');
    final response = await http.get(url, headers: config.headers);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'] as List;
      return data.map((b) => Bank.fromJson(b)).toList();
    } else {
      throw Exception('Failed to load banks');
    }
  }

  Future<VerificationResponse> verifyAccount(
    String accountNumber,
    String bankCode,
  ) async {
    final url = Uri.parse(
      '${config.baseUrl}/bank/name-enquiry?accountNumber=$accountNumber&bankCode=$bankCode',
    );
    final response = await http.get(url, headers: config.headers);

    if (response.statusCode == 200) {
      log("This is the service verify - ${response.body}");
      return VerificationResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Verification failed');
    }
  }
}
