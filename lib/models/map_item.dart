import 'package:parkochi/models/getparkingslist_model.dart';

class MapItem {
  final String id;
  final String name;
  final String location;
  final double latitude;
  final double longitude;
  final String image;
  final String distance;
  final int availability;
  final List<String> vehicleType;
  final String displaytag;
  final int reservation;
  final String orgid;
  final String cancellation;

  MapItem(
      {required this.id,
      required this.name,
      required this.location,
      required this.latitude,
      required this.longitude,
      required this.image,
      required this.distance,
      required this.availability,
      required this.vehicleType,
      required this.displaytag,
      required this.reservation,
      required this.orgid,
      required this.cancellation});

  factory MapItem.fromPlace(Map<String, dynamic> place) {
    return MapItem(
        id: place['place_id'],
        name: place['name'],
        location: place['vicinity'],
        latitude: place['geometry']['location']['lat'],
        longitude: place['geometry']['location']['lng'],
        image: "",
        distance: "",
        availability: 0,
        vehicleType: [],
        displaytag: "",
        reservation: 0,
        orgid: "",
        cancellation: "");
  }

  factory MapItem.fromOrganization(ParkingsList org) {
    return MapItem(
        id: org.parkingSpaceId,
        name: org.parkingSpaceName,
        location: org.location,
        latitude: org.latitude,
        longitude: org.longitude,
        image: org.imageUrl.isNotEmpty ? org.imageUrl.first : "",
        distance: org.distanceInKm,
        availability: org.availability,
        vehicleType: org.vehicleType,
        displaytag: org.displaytag,
        reservation: org.reservation,
        orgid: org.orgid,
        cancellation: org.cancellation);
  }
}
