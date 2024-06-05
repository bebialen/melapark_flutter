import 'post/log_code_model.dart';

class GoogleRegisterResponse {
  final bool status;
  final List<dynamic> response;

  GoogleRegisterResponse({
    required this.status,
    required this.response,
  });

  factory GoogleRegisterResponse.fromJson(Map<String, dynamic> json) {
    return GoogleRegisterResponse(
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

  String get authToken {
    final dynamic tokenObj = response[1][0];
    return tokenObj['_token'];
  }
}
