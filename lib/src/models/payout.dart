/*
* Created by Connel Asikong on 16/01/2026
*
*/

abstract class PayoutDestination {
  final String amount;
  final String currency;
  final String narration;

  PayoutDestination({
    required this.amount,
    required this.currency,
    required this.narration,
  });

  Map<String, dynamic> toJson();
}

class Payout extends PayoutDestination {
  final String bankCode;
  final String accountNumber;

  Payout({
    required super.amount,
    required super.currency,
    required super.narration,
    required this.bankCode,
    required this.accountNumber,
  });

  @override
  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currency': currency,
      'narration': narration,
      'destination_type': 'bank_account',
      'bank_code': bankCode,
      'account_number': accountNumber,
    };
  }
}

/// For KES (M-Pesa) or GHS Payouts
class MobileMoneyPayout extends PayoutDestination {
  final String phoneNumber;
  final String operator; // e.g., 'safaricom', 'airtel'

  MobileMoneyPayout({
    required super.amount,
    required super.currency,
    required super.narration,
    required this.phoneNumber,
    required this.operator,
  });

  @override
  Map<String, dynamic> toJson() => {
    'amount': amount,
    'currency': currency,
    'narration': narration,
    'destination_type': 'mobile_money',
    'phone_number': phoneNumber,
    'operator': operator,
  };
}
