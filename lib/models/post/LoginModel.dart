import 'log_code_model.dart';

class LoginModel {
  LoginModel({
    required this.status,
    required this.response,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }
  final bool status;
  final List<dynamic> response;

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }
}
