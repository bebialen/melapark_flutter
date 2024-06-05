import 'log_code_model.dart';

class BookingExtendCancelApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingExtendCancelApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingExtendCancelApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingExtendCancelApiResponse(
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
