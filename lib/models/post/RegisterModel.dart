import 'log_code_model.dart';

class RegisterModel {
  RegisterModel({
    required this.status,
    required this.response,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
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
