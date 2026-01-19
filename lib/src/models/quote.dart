import 'dart:developer';

class QuoteRequest {
  final int amount;
  final String sourceCurrency;
  final String targetCurrency;
  final String paymentMethod;
  final String paymentCurrency;
  final bool autopayout;
  final Beneficiary beneficiary;

  QuoteRequest({
    required this.amount,
    required this.sourceCurrency,
    required this.targetCurrency,
    required this.paymentMethod,
    required this.paymentCurrency,
    required this.autopayout,
    required this.beneficiary,
  });

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'sourceCurrency': sourceCurrency,
      'targetCurrency': targetCurrency,
      'paymentMethod': paymentMethod,
      'paymentCurrency': paymentCurrency,
      'autopayout': autopayout,
      'beneficiary': beneficiary.toJson(),
    };
  }
}

class Beneficiary {
  final String bankAccountNumber;
  final String bankAccountName;
  final String bankCode;
  final String bankName;

  Beneficiary({
    required this.bankAccountNumber,
    required this.bankAccountName,
    required this.bankCode,
    required this.bankName,
  });

  Map<String, dynamic> toJson() {
    return {
      'bankAccountNumber': bankAccountNumber,
      'bankAccountName': bankAccountName,
      'bankCode': bankCode,
      'bankName': bankName,
    };
  }
}

class QuoteResponse {
  final String status;
  final String? message;
  final QuoteData? data;

  QuoteResponse({required this.status, this.message, this.data});

  factory QuoteResponse.fromJson(Map<String, dynamic> json) {
    log("QuoteResponse - ${json['data']}");
    return QuoteResponse(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null ? QuoteData.fromJson(json['data']) : null,
    );
  }
}

class QuoteData {
  final String id;
  final double exchangeRate;
  final double usdToTargetCurrencyRate;
  final String sourceCurrency;
  final String targetCurrency;
  final double transactionFeesInSourceCurrency;
  final String transactionFeesInTargetCurrency;
  final int amountInSourceCurrency;
  final String amountInTargetCurrency;
  final String paymentMethod;
  final String expiry;
  final bool isValid;
  final String invoice;
  final String hash;
  final int totalAmountInSourceCurrency;
  final int customerInternalFee;
  final String? createdAt;
  final String? updatedAt;

  QuoteData({
    required this.id,
    required this.exchangeRate,
    required this.usdToTargetCurrencyRate,
    required this.sourceCurrency,
    required this.targetCurrency,
    required this.transactionFeesInSourceCurrency,
    required this.transactionFeesInTargetCurrency,
    required this.amountInSourceCurrency,
    required this.amountInTargetCurrency,
    required this.paymentMethod,
    required this.expiry,
    required this.isValid,
    required this.invoice,
    required this.hash,
    required this.totalAmountInSourceCurrency,
    required this.customerInternalFee,
    this.createdAt,
    this.updatedAt,
  });

  factory QuoteData.fromJson(Map<String, dynamic> json) {
    return QuoteData(
      id: json['id'],
      exchangeRate: (json['exchangeRate'] as num).toDouble(),
      usdToTargetCurrencyRate: (json['usdToTargetCurrencyRate'] as num)
          .toDouble(),
      sourceCurrency: json['sourceCurrency'],
      targetCurrency: json['targetCurrency'],
      transactionFeesInSourceCurrency:
          (json['transactionFeesInSourceCurrency'] as num).toDouble(),
      transactionFeesInTargetCurrency: json['transactionFeesInTargetCurrency']
          .toString(),
      amountInSourceCurrency: json['amountInSourceCurrency'],
      amountInTargetCurrency: json['amountInTargetCurrency'].toString(),
      paymentMethod: json['paymentMethod'],
      expiry: json['expiry'],
      isValid: json['isValid'],
      invoice: json['invoice'],
      hash: json['hash'],
      totalAmountInSourceCurrency: json['totalAmountInSourceCurrency'],
      customerInternalFee: json['customerInternalFee'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
