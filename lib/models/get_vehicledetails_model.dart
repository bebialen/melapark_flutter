import 'post/log_code_model.dart';

class VehicleResponse {
  bool status;
  List<dynamic> response;

  VehicleResponse({required this.status, required this.response});

  factory VehicleResponse.fromJson(Map<String, dynamic> json) {
    return VehicleResponse(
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

  List<Vehicle> get vehicles {
    final List<dynamic> vehiclesJson = response[1];
    return vehiclesJson.map((json) => Vehicle.fromJson(json)).toList();
  }

  List<Map<String, dynamic>> get serverStatus {
    return response[2];
  }
}

class Vehicle {
  int? id;
  String? vehicleNo;
  String? vehicleType;
  String? vehMake;
  String? vehModel;
  String? vehColor;
  int? isPrimary;
  int? isOwner;
  String? ownerPhone;
  int? isVerified;
  String? segment;

  Vehicle(
      {this.id,
      this.vehicleNo,
      this.vehicleType,
      this.vehMake,
      this.vehModel,
      this.vehColor,
      this.isPrimary,
      this.isOwner,
      this.ownerPhone,
      this.isVerified,
      this.segment});

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      vehicleNo: json['vehicleno'] ,
      vehicleType: json['vehicletype'],
      vehMake: json['vehmake'],
      vehModel: json['vehmodel'],
      vehColor: json['vehcolor'],
      isPrimary: json['isprimary'],
      isOwner: json['isowner'],
      ownerPhone: json['ownerphone'],
      isVerified: json['isverified'],
      segment: json['segment'],
    );
  }
}
