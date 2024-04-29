import 'package:equatable/equatable.dart';

class OrganizationDetailsModel extends Equatable {
  final int? logcode;
  final String? logmsg;

  const OrganizationDetailsModel({
    this.logcode,
    this.logmsg,
  });

  factory OrganizationDetailsModel.fromJson(Map<String, dynamic> json) {
    return OrganizationDetailsModel(
      logcode: json['_logcode'],
      logmsg: json['_logmsg'],
    );
  }

  @override
  List<Object?> get props => [logcode, logmsg];
}

class OrganizationModel extends Equatable {
  final int ?id;
  final String? orgname;
  final String? email;
  final String? empid;
  final int? status;
  final String? orgid;
  final String? entpname;
  final int? compid;

  const OrganizationModel({
    required this.id,
    required this.orgname,
    required this.email,
    required this.empid,
    required this.status,
    required this.orgid,
    required this.entpname,
    required this.compid,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) {
    return OrganizationModel(
      id: json['id'],
      orgname: json['orgname'],
      email: json['email'],
      empid: json['empid'],
      status: json['status'],
      orgid: json['orgid'],
      entpname: json['entpname'],
      compid: json['compid'],
    );
  }

  @override
  List<Object?> get props =>
      [id, orgname, email, empid, status, orgid, entpname, compid];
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
    return ServerStatusModel(
      fieldCount: json['fieldCount'],
      affectedRows: json['affectedRows'],
      insertId: json['insertId'],
      serverStatus: json['serverStatus'],
      warningCount: json['warningCount'],
      message: json['message'],
      protocol41: json['protocol41'],
      changedRows: json['changedRows'],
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
