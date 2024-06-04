import 'post/log_code_model.dart';

class PrebookTimingApiResponse {
  final bool status;
  final List<dynamic> response;

  PrebookTimingApiResponse({required this.status, required this.response});

  factory PrebookTimingApiResponse.fromJson(Map<String, dynamic> json) {
    return PrebookTimingApiResponse(
        status: json['Status'], response: List<dynamic>.from(json['Response']));
  }
  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }
}
