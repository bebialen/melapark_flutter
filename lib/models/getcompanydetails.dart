import 'package:equatable/equatable.dart';

class CompanyDetailsModel extends Equatable {
  final int? logcode;
  final String? logmsg;

  const CompanyDetailsModel({
    this.logcode,
    this.logmsg,
  });

  factory CompanyDetailsModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? response = json['Response'];
    final Map<String, dynamic> responseItem = response?[0][0] ?? {};
    return CompanyDetailsModel(
      logcode: responseItem['_logcode'],
      logmsg: responseItem['_logmsg'],
    );
  }

  @override
  List<Object?> get props => [logcode, logmsg];
}

class OrganizationModel extends Equatable {
  final int orgid;
  final String orgname;

  const OrganizationModel({
    required this.orgid,
    required this.orgname,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic>? response = json['Response'];
    final Map<String, dynamic> orgData = response?[1][0] ?? {};
    return OrganizationModel(
      orgid: orgData['orgid'],
      orgname: orgData['orgname'],
    );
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
