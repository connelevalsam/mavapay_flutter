class VerificationResponse {
  final String status;
  final String? message;
  final VerificationData? data;

  VerificationResponse({required this.status, this.message, this.data});

  factory VerificationResponse.fromJson(Map<String, dynamic> json) {
    return VerificationResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null
          ? VerificationData.fromJson(json['data'])
          : null,
    );
  }
}

class VerificationData {
  final String accountName;
  final String accountNumber;
  final String bankCode;

  VerificationData({
    required this.accountName,
    required this.accountNumber,
    required this.bankCode,
  });

  factory VerificationData.fromJson(Map<String, dynamic> json) {
    return VerificationData(
      accountName: json['accountName'],
      accountNumber: json['accountNumber'],
      bankCode: json['bankCode'],
    );
  }
}
