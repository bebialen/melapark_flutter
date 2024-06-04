import 'post/log_code_model.dart';

class GetOrgDetailsModel {
  final int id;
  final String? orgname;
  final String email;
  final String empid;
  final int status;
  final String orgid;
  final String entpname;
  final int? compid;

  const GetOrgDetailsModel({
    required this.id,
    required this.orgname,
    required this.email,
    required this.empid,
    required this.status,
    required this.orgid,
    required this.entpname,
    required this.compid,
  });

  factory GetOrgDetailsModel.fromJson(Map<String, dynamic> json) {
    return GetOrgDetailsModel(
      id: json['id'],
      orgname: json['orgname'],
      email: json['email'],
      empid: json['empid'] == 'undefined' ? '' : json['empid'],
      status: json['status'],
      orgid: json['orgid'],
      entpname: json['entpname'],
      compid: json['compid'],
    );
  }
}

class GetOrgDetailsApiResponse {
  final bool status;
  final List<dynamic> response;

  GetOrgDetailsApiResponse({
    required this.status,
    required this.response,
  });

  factory GetOrgDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return GetOrgDetailsApiResponse(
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

  List<GetOrgDetailsModel> get orgDetails {
    final List<dynamic> detailsJson = response[1];
    return detailsJson
        .map((json) => GetOrgDetailsModel.fromJson(json))
        .toList();
  }
}
