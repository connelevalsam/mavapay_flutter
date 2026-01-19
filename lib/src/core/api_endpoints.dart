/*
* Created by Connel Asikong on 16/01/2026
*
*/

class ApiEndpoints {
  static const String baseUrl = "https://staging.api.mavapay.co/api/v1";
  static const String getBanks = "$baseUrl/bank/bankcode?country=NG";
  static const String nameEnquiry = "$baseUrl/bank/name-enquiry";
  static const String createQuote = "$baseUrl/quote";
}
