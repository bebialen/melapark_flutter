import 'post/log_code_model.dart';

class ProfileResponse {
  bool status;
  List<dynamic> response;

  ProfileResponse({required this.status, required this.response});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) {
    return ProfileResponse(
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

  List<UserProfile> get userProfiles {
    final List<dynamic> userProfileJson = response[1];
    return userProfileJson.map((json) => UserProfile.fromJson(json)).toList();
  }

  List<Vehicle> get vehicles {
    final List<dynamic> vehiclesJson = response[2];
    return vehiclesJson.map((json) => Vehicle.fromJson(json)).toList();
  }

  List<Organization> get organizations {
    final List<dynamic> orgJson = response[3];
    return orgJson.map((json) => Organization.fromJson(json)).toList();
  }
}

class UserProfile {
  String? fullName;
  String? phone;
  String? email;
  String? imageUrl;
  int? isEmailVerified;

  UserProfile(
      {this.fullName,
      this.phone,
      this.email,
      this.imageUrl,
      this.isEmailVerified});

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['fullname'],
      phone: json['phone'],
      email: json['email'],
      imageUrl: json['imageurl'],
      isEmailVerified: json['isemailverified'],
    );
  }
}

class Vehicle {
  int? id;
  String? vehicleNo;
  String? vehicleType;
  int? isPrimary;
  int? isVerified;
  int? isOwner;

  Vehicle(
      {this.id,
      this.vehicleNo,
      this.vehicleType,
      this.isPrimary,
      this.isVerified,
      this.isOwner});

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
  int? id;
  String? orgName;
  String? email;
  String? empId;
  int? status;

  Organization({this.id, this.orgName, this.email, this.empId, this.status});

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
