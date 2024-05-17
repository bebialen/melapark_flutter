import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

Future<String> printCurrentLocationName() async {
  print('current location name get called');
  bool serviceEnabled;
  LocationPermission permission;

  // Check if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled, return an empty string.
    return '';
  }
  // Check for location permission.
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permission denied, return an empty string.
      return '';
    }
  }

  if (permission == LocationPermission.deniedForever) {
    // Permissions are permanently denied, return an empty string.
    return '';
  }

  // Get the current location.
  Position position = await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  // Reverse geocode the coordinates to get the address.
  List<Placemark> placemarks = await placemarkFromCoordinates(
    position.latitude,
    position.longitude,
  );

  // Check if there are any placemarks.
  if (placemarks.isNotEmpty) {
    // Return the name of the current location.
    Placemark placemark = placemarks.first;
    return placemark.name ?? 'Unknown location';
  } else {
    // Return an empty string if the location name couldn't be retrieved.
    return '';
  }
}
