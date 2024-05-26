import 'package:winpark/models/getparkingslist_model.dart';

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

  MapItem(
      {required this.id,
      required this.name,
      required this.location,
      required this.latitude,
      required this.longitude,
      required this.image,
      required this.distance,
      required this.availability,
      required this.vehicleType});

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
        vehicleType: []);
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
        vehicleType: org.vehicleType);
  }
}
