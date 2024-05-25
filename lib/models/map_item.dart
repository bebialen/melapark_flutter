import 'package:winpark/models/getparkingslist_model.dart';

class MapItem {
  final String id;
  final String name;
  final String location;
  final double latitude;
  final double longitude;

  MapItem({
    required this.id,
    required this.name,
    required this.location,
    required this.latitude,
    required this.longitude,
  });

  factory MapItem.fromPlace(Map<String, dynamic> place) {
    return MapItem(
      id: place['place_id'],
      name: place['name'],
      location: place['vicinity'],
      latitude: place['geometry']['location']['lat'],
      longitude: place['geometry']['location']['lng'],
    );
  }

  factory MapItem.fromOrganization(ParkingsList org) {
    return MapItem(
      id: org.parkingSpaceId,
      name: org.parkingSpaceName,
      location: org.location,
      latitude: org.latitude,
      longitude: org.longitude,
    );
  }
}
