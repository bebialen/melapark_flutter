import 'package:equatable/equatable.dart';

import 'post/log_code_model.dart';

class GetEnterpriseDetailsResponse {
  bool status;
  List<dynamic> response;

  GetEnterpriseDetailsResponse({required this.status, required this.response});

  factory GetEnterpriseDetailsResponse.fromJson(Map<String, dynamic> json) {
    return GetEnterpriseDetailsResponse(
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

  List<Organization> get organizations {
    final List<dynamic> orgJson = response[1];
    return orgJson.map((json) => Organization.fromJson(json)).toList();
  }
}

class Organization {
  String? orgid;
  String? orgname;

  Organization({
    required this.orgid,
    required this.orgname,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      orgid: json['orgid'],
      orgname: json['orgname'],
    );
  }
  @override
  List<Object?> get props => [orgid, orgname];
}
