import 'package:equatable/equatable.dart';

class ParkingspaceEntity extends Equatable{
  final int ? id;
  final String ? orgname;
  final String ? location;
  final String ? longitude;
  final String ? latitude;
  final String ? vehicletype;
  final int ? reservation;
  final int ? count;
  final String ? distanceinkm;
  final String ? availability;
  final String ? org_type;
  final String ? displaytag;
  final String ? phone;

  const ParkingspaceEntity ({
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

  @override
  List < Object ? > get props{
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