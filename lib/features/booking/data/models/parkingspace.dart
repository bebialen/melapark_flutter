import 'package:winpark/features/booking/domain/entities/parkingspace.dart';

class ParkingspaceModel extends ParkingspaceEntity{

  const ParkingspaceModel({
    int ? id,
    String ? orgname,
    String ? location,
    String ? longitude,
    String ? latitude,
    String ? vehicletype,
    int ? reservation,
    int ? count,
    String ? distanceinkm,
    String ? availability,
    String ? org_type,
    String ? displaytag,
    String ? phone,
}): super(orgname: orgname,location: location,longitude: longitude,latitude: latitude,vehicletype: vehicletype,count: count,distanceinkm: distanceinkm,availability: availability,phone: phone ,displaytag: displaytag);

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
      availability: map['availability'] != null ? map['availability'].toString() : "0",
      phone: map['phone'] != null ? map['phone'].toString() : "",
    );
  }
}