import 'package:equatable/equatable.dart';

class ParkingspaceModel extends Equatable {
  final int? id;
  final String? orgname;
  final String? location;
  final String? longitude;
  final String? latitude;
  final String? vehicletype;
  final int? reservation;
  final int? count;
  final String? distanceinkm;
  final String? availability;
  final String? org_type;
  final String? displaytag;
  final String? phone;

  const ParkingspaceModel({
    this.id,
    this.orgname,
    this.location,
    this.longitude,
    this.latitude,
    this.vehicletype,
    this.reservation,
    this.count,
    this.distanceinkm,
    this.availability,
    this.org_type,
    this.displaytag,
    this.phone,
  });

  factory ParkingspaceModel.fromJson(Map<String, dynamic> map) {
    String vehicleTypeString = "";

    // Check if 'vehicletype' is a list and not null
    if (map['vehicletype'] is List<dynamic>) {
      vehicleTypeString = (map['vehicletype'] as List<dynamic>).join(", ");
    }

    return ParkingspaceModel(
      orgname: map['orgname'] ?? "",
      location: map['location'] ?? "",
      displaytag: map['displaytag'] ?? "",
      vehicletype: vehicleTypeString,
      count: map['count'] ?? 0,
      distanceinkm: map['distanceinkm'] ?? "",
      availability:
          map['availability'] != null ? map['availability'].toString() : "0",
      phone: map['phone'] != null ? map['phone'].toString() : "",
    );
  }

  @override
  List<Object?> get props {
    return [
      id,
      orgname,
      location,
      longitude,
      latitude,
      vehicletype,
      reservation,
      count,
      distanceinkm,
      availability,
      org_type,
      displaytag,
      phone
    ];
  }
}
