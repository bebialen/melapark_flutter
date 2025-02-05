import 'package:parkochi/models/post/log_code_model.dart';

class BookingCancelApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingCancelApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingCancelApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingCancelApiResponse(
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
