import 'log_code_model.dart';

class BookingExtendConfirmApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingExtendConfirmApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingExtendConfirmApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingExtendConfirmApiResponse(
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
