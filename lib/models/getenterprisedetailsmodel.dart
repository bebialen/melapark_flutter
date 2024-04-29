import 'package:equatable/equatable.dart';

class EnterpriseDetailsModel extends Equatable {
  final int? logcode;
  final String? logmsg;

  const EnterpriseDetailsModel({
    this.logcode,
    this.logmsg,
  });

  factory EnterpriseDetailsModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? response = json['Response'];
    final Map<String, dynamic> responseItem = response?[0][0] ?? {};
    return EnterpriseDetailsModel(
      logcode: responseItem['_logcode'],
      logmsg: responseItem['_logmsg'],
    );
  }

  @override
  List<Object?> get props => [logcode, logmsg];
}

class OrganizationModel extends Equatable {
  final String orgid;
  final String orgname;

  const OrganizationModel({
    required this.orgid,
    required this.orgname,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? response = json['Response'];
    final List<dynamic>? orgData = response?[1];
    final List<OrganizationModel> organizations =
        orgData?.map((data) {
          return OrganizationModel(
            orgid: data['orgid'],
            orgname: data['orgname'],
          );
        }).toList() ??
            [];
    return organizations.isNotEmpty ? organizations.first : OrganizationModel(orgid: '', orgname: '');
  }

  @override
  List<Object?> get props => [orgid, orgname];

}

class ServerStatusModel extends Equatable {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  const ServerStatusModel({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  factory ServerStatusModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? response = json['Response'][2];
    return ServerStatusModel(
      fieldCount: response?['fieldCount'] ?? 0,
      affectedRows: response?['affectedRows'] ?? 0,
      insertId: response?['insertId'] ?? 0,
      serverStatus: response?['serverStatus'] ?? 0,
      warningCount: response?['warningCount'] ?? 0,
      message: response?['message'] ?? '',
      protocol41: response?['protocol41'] ?? false,
      changedRows: response?['changedRows'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [
    fieldCount,
    affectedRows,
    insertId,
    serverStatus,
    warningCount,
    message,
    protocol41,
    changedRows,
  ];
}

class GetEnterpriseDetailsApiResponse extends Equatable {
  final bool status;
  final List<dynamic> response;

  GetEnterpriseDetailsApiResponse({
    required this.status,
    required this.response,
  });

  factory GetEnterpriseDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return GetEnterpriseDetailsApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<EnterpriseDetailsModel> get details {
    final List<dynamic> detailsJson = response[0];
    return detailsJson.map((json) => EnterpriseDetailsModel.fromJson(json)).toList();
  }

  List<OrganizationModel> get organizations {
    final List<dynamic> orgJson = response[1];
    return orgJson.map((json) => OrganizationModel.fromJson(json)).toList();
  }

  ServerStatusModel get serverStatus {
    final Map<String, dynamic> statusJson = response[2];
    return ServerStatusModel.fromJson(statusJson);
  }

  @override
  List<Object?> get props => [status, response];
}
