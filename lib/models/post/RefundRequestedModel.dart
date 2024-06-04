import 'log_code_model.dart';

class RefundRequestedApiResponse {
  final bool status;
  final List<dynamic> response;

  RefundRequestedApiResponse({
    required this.status,
    required this.response,
  });

  factory RefundRequestedApiResponse.fromJson(Map<String, dynamic> json) {
    return RefundRequestedApiResponse(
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
