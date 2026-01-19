/*
* Created by Connel Asikong on 16/01/2026
*
*/

class Bank {
  final String name;
  final String code;

  Bank({required this.name, required this.code});

  factory Bank.fromJson(Map<String, dynamic> json) {
    return Bank(name: json['bankName'], code: json['nipBankCode']);
  }
}
