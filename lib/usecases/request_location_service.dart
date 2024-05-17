import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';

class RequestLocationPermissionUseCase {
  Future<bool> call() async {
    // // Request location permission
    // print("requesting permission");
    // PermissionStatus status = await Permission.location
    //     .onDeniedCallback(() => false)
    //     .onGrantedCallback(() async {
    //   bool locationServicesEnabled =
    //       await Geolocator.isLocationServiceEnabled();

    //   // If location services are not enabled, prompt the user to enable them
    //   if (!locationServicesEnabled) {
    //     await Geolocator.openLocationSettings();
    //     // Re-check location services status after opening settings
    //     locationServicesEnabled = await Geolocator.isLocationServiceEnabled();
    //   }
    // }).request();
    // print("status$status");

    // // If permission is granted, check if location services are enabled
    // if (status.isGranted) {
    //   print("granted$status");
    // }

    return false; // Return false if permission is not granted
  }

  // Define the getCurrentLocation method
  Future<Position?> getCurrentLocation() async {
    // Check if location permission is granted
    PermissionStatus status = await Permission.location.status;
    if (status.isGranted) {
      // Get the current position with high accuracy
      return await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
    } else {
      // If permission is not granted, return an exception or handle accordingly
      // throw PermissionDeniedException();
    }
    return null;
  }
}

// Custom exception for permission denied case
class PermissionDeniedException implements Exception {
  @override
  String toString() => 'Location permission not granted';
}
