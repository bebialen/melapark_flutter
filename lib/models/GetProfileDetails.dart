import 'package:equatable/equatable.dart';

class GetProfileDetailsModel extends Equatable {
  final bool status;
  final List<List<Map<String, dynamic>>> response;

  const GetProfileDetailsModel({
    required this.status,
    required this.response,
  });

  factory GetProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return GetProfileDetailsModel(
      status: json['Status'] ?? false,
      response: List<List<Map<String, dynamic>>>.from(
          json['Response'].map<List<Map<String, dynamic>>>((item) {
        if (item is List) {
          return List<Map<String, dynamic>>.from(item.map<Map<String, dynamic>>(
              (subItem) => Map<String, dynamic>.from(subItem)));
        } else {
          return [];
        }
      })),
    );
  }

  @override
  List<Object?> get props => [status, response];
}

class LogInfo extends Equatable {
  final int logCode;
  final String logMessage;

  const LogInfo({required this.logCode, required this.logMessage});

  factory LogInfo.fromJson(Map<String, dynamic> json) {
    return LogInfo(
      logCode: json['_logcode'],
      logMessage: json['_logmsg'],
    );
  }

  @override
  List<Object?> get props => [logCode, logMessage];
}

class UserProfile extends Equatable {
  final String fullname;
  final String phone;
  final String email;
  final String imageUrl;
  final int isEmailVerified;

  const UserProfile({
    required this.fullname,
    required this.phone,
    required this.email,
    required this.imageUrl,
    required this.isEmailVerified,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullname: json['fullname'],
      phone: json['phone'],
      email: json['email'],
      imageUrl: json['imageurl'],
      isEmailVerified: json['isemailverified'],
    );
  }

  @override
  List<Object?> get props =>
      [fullname, phone, email, imageUrl, isEmailVerified];
}

class Vehicle extends Equatable {
  final int id;
  final String vehicleNo;
  final String vehicleType;
  final int isPrimary;
  final int isVerified;
  final int isOwner;

  const Vehicle({
    required this.id,
    required this.vehicleNo,
    required this.vehicleType,
    required this.isPrimary,
    required this.isVerified,
    required this.isOwner,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      vehicleNo: json['vehicleno'],
      vehicleType: json['vehicletype'],
      isPrimary: json['isprimary'],
      isVerified: json['isverified'],
      isOwner: json['isowner'],
    );
  }

  @override
  List<Object?> get props =>
      [id, vehicleNo, vehicleType, isPrimary, isVerified, isOwner];
}

class Organization extends Equatable {
  final int id;
  final String orgName;
  final String email;
  final String empId;
  final int status;

  const Organization({
    required this.id,
    required this.orgName,
    required this.email,
    required this.empId,
    required this.status,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id'],
      orgName: json['orgname'],
      email: json['email'],
      empId: json['empid'],
      status: json['status'],
    );
  }

  @override
  List<Object?> get props => [id, orgName, email, empId, status];
}

class Metadata extends Equatable {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  const Metadata({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) {
    return Metadata(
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
        changedRows
      ];
}
