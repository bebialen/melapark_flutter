import 'log_code_model.dart';

class DeleteOrgDetailsResponse {
  final bool status;
  final List<dynamic> response;
  // final ResponseDetails details;

  DeleteOrgDetailsResponse({
    required this.status,
    required this.response,
    // required this.details,
  });

  factory DeleteOrgDetailsResponse.fromJson(Map<String, dynamic> json) {
    return DeleteOrgDetailsResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
      // details: ResponseDetails.fromJson(json['Response'].last),
    );
  }

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  List<Map<String, dynamic>> get logCodes {
    return response[0];
  }
}
