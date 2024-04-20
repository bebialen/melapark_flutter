import 'package:equatable/equatable.dart';

class GetProfileDetailsEntity extends Equatable {
  final bool status;
  final List<List<Map<String, dynamic>>> response;

  const GetProfileDetailsEntity({
    required this.status,
    required this.response,
  });

  @override
  List<Object?> get props => [status, response];
}

class LogInfoEntity extends Equatable {
  final int logCode;
  final String logMessage;

  const LogInfoEntity({
    required this.logCode,
    required this.logMessage,
  });

  @override
  List<Object?> get props => [logCode, logMessage];
}

class UserProfileEntity extends Equatable {
  final String fullname;
  final String phone;
  final String email;
  final String imageUrl;
  final int isEmailVerified;

  const UserProfileEntity({
    required this.fullname,
    required this.phone,
    required this.email,
    required this.imageUrl,
    required this.isEmailVerified,
  });

  @override
  List<Object?> get props => [fullname, phone, email, imageUrl, isEmailVerified];
}

class VehicleEntity extends Equatable {
  final int id;
  final String vehicleNo;
  final String vehicleType;
  final int isPrimary;
  final int isVerified;
  final int isOwner;

  const VehicleEntity({
    required this.id,
    required this.vehicleNo,
    required this.vehicleType,
    required this.isPrimary,
    required this.isVerified,
    required this.isOwner,
  });

  @override
  List<Object?> get props => [id, vehicleNo, vehicleType, isPrimary, isVerified, isOwner];
}

class OrganizationEntity extends Equatable {
  final int id;
  final String orgName;
  final String email;
  final String empId;
  final int status;

  const OrganizationEntity({
    required this.id,
    required this.orgName,
    required this.email,
    required this.empId,
    required this.status,
  });

  @override
  List<Object?> get props => [id, orgName, email, empId, status];
}

class MetadataEntity extends Equatable {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  const MetadataEntity({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  @override
  List<Object?> get props => [fieldCount, affectedRows, insertId, serverStatus, warningCount, message, protocol41, changedRows];
}
