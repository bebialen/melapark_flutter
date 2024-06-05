import 'log_code_model.dart';

class BookingConfirmApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingConfirmApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingConfirmApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingConfirmApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }
}
