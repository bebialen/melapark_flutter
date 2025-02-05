import 'package:parkochi/blocks/getcompanydetails/remote_getcompanydetails_event.dart';

import 'post/log_code_model.dart';

class GetCompanyDetailsApiResponse {
  bool status;
  List<dynamic> response;

  GetCompanyDetailsApiResponse({required this.status, required this.response});

  factory GetCompanyDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return GetCompanyDetailsApiResponse(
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

  List<Map<String, dynamic>> get logCodes {
    return response[0];
  }

  List<CompanyDetails> get getCompanyDetails {
    final List<dynamic> companyJson = response[1];
    return companyJson.map((json) => CompanyDetails.fromJson(json)).toList();
  }

  List<Map<String, dynamic>> get serverStatus {
    return response[2];
  }
}

class CompanyDetails {
  int? orgid;
  String? orgname;

  CompanyDetails({this.orgid, this.orgname});

  factory CompanyDetails.fromJson(Map<String, dynamic> json) {
    return CompanyDetails(
      orgid: json['orgid'],
      orgname: json['orgname'],
    );
  }
}
