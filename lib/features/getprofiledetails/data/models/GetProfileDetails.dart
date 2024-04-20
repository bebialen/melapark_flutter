
import 'package:winpark/features/getprofiledetails/domain/entity/getprofiledetailsentity.dart';

class GetProfileDetailsModel extends GetProfileDetailsEntity {
  final bool status;
  final List<List<Map<String, dynamic>>> response;

  GetProfileDetailsModel({
    required this.status,
    required this.response,
  }): super(status: status, response: response);

  factory GetProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return GetProfileDetailsModel(
      status: json['Status'] ?? false,
      response: List<List<Map<String, dynamic>>>.from(json['Response'].map<List<Map<String, dynamic>>>((item) {
        if (item is List) {
          return List<Map<String, dynamic>>.from(item.map<Map<String, dynamic>>((subItem) => Map<String, dynamic>.from(subItem)));
        } else {
          return [];
        }
      })),
    );
  }
}

class LogInfo {
  final int logCode;
  final String logMessage;

  LogInfo({required this.logCode, required this.logMessage});

  factory LogInfo.fromJson(Map<String, dynamic> json) {
    return LogInfo(
      logCode: json['_logcode'],
      logMessage: json['_logmsg'],
    );
  }
}

class UserProfile {
  final String fullname;
  final String phone;
  final String email;
  final String imageUrl;
  final int isEmailVerified;

  UserProfile({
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
}

class Vehicle {
  final int id;
  final String vehicleNo;
  final String vehicleType;
  final int isPrimary;
  final int isVerified;
  final int isOwner;

  Vehicle({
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
}

class Organization {
  final int id;
  final String orgName;
  final String email;
  final String empId;
  final int status;

  Organization({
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
}

class Metadata {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  Metadata({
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
}
