/*
* Created by Connel Asikong on 16/01/2026
*
*/

class PayoutRequest {
  final int amount; // In Kobo
  final String bankAccountNumber;
  final String bankAccountName;
  final String bankCode;
  final String bankName;

  PayoutRequest({
    required this.amount,
    required this.bankAccountNumber,
    required this.bankAccountName,
    required this.bankCode,
    required this.bankName,
  });

  Map<String, dynamic> toJson() => {
    "amount": amount,
    "sourceCurrency": "BTCSAT",
    "targetCurrency": "NGNKOBO",
    "paymentMethod": "LIGHTNING",
    "paymentCurrency": "NGNKOBO",
    "autopayout": true,
    "beneficiary": {
      "bankAccountNumber": bankAccountNumber,
      "bankAccountName": bankAccountName,
      "bankCode": bankCode,
      "bankName": bankName,
    },
  };
}

class PayoutResponse {
  final bool status;
  final String message;
  final String? transactionId;
  final String? mavapayReference;

  PayoutResponse({
    required this.status,
    required this.message,
    this.transactionId,
    this.mavapayReference,
  });

  factory PayoutResponse.fromJson(Map<String, dynamic> json) {
    return PayoutResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      transactionId: json['data']?['id'],
      mavapayReference: json['data']?['reference'],
    );
  }
}
