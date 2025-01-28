import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart' as Geocoding;
import 'package:location/location.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';

class LocationServiceBloc
    extends Bloc<LocationServiceEvent, LocationServiceState> {
  final Location _location = Location();

  LocationServiceBloc() : super(LocationInitial()) {
    on<RequestLocationPermission>(_onRequestLocationPermission);
    on<EnableLocationService>(_onEnableLocationService);
    on<GetLocation>(_onGetLocation);
  }

  Future<void> _onRequestLocationPermission(RequestLocationPermission event,
      Emitter<LocationServiceState> emit) async {
    final hasPermission = await _location.hasPermission();
    if (hasPermission == PermissionStatus.granted) { //heres where the block should go
      emit(LocationPermissionGranted());

      print('location permission grantedsssss');


    } else {
      final permissionResult = await _location.requestPermission();
      if (permissionResult == PermissionStatus.granted) {
        emit(LocationPermissionGranted());

        print('location permission granted');
      } else {
        emit(LocationPermissionDenied());
        print("permission denied");
      }
    }
  }

  Future<void> _onEnableLocationService(
      EnableLocationService event, Emitter<LocationServiceState> emit) async {
    final serviceEnabled = await _location.serviceEnabled();
    if (serviceEnabled) {
      emit(LocationServiceEnabled());

      print('the location service enabled');

    } else {
      final serviceRequestResult = await _location.requestService();
      if (serviceRequestResult) {
        emit(LocationServiceEnabled());
      } else {
        emit(LocationServiceDisabled());
      }
    }
  }

  Future<void> _onGetLocation(
      GetLocation event, Emitter<LocationServiceState> emit) async {
    try {
      final locationData = await _location.getLocation();
      List<Geocoding.Placemark> placemarks =
          await Geocoding.placemarkFromCoordinates(
        locationData.latitude!,
        locationData.longitude!,
      );
      final hasPermission = await _location.hasPermission();
      print('has permission ${hasPermission}');
      if(hasPermission == PermissionStatus.denied){
        emit(LocationPermissionDenied());
      }else{
        print('the location is ${locationData}'); //cant able to fetch location data
        //geocoding needs configs maybe

        //in that case the problem should be with sensors in ios simulators

        String locationName = 'Unknown location';
        // Check if there are any placemarks.
        if (placemarks.isNotEmpty) {
          // Return the name of the current location.
          Geocoding.Placemark placemark = placemarks.first;
          if (placemark.name != null) {
            locationName = placemark.name ?? locationName;
          }
        }
        emit(LocationLoaded(
            latitude: locationData.latitude!,
            longitude: locationData.longitude!,
            locationData: locationData,
            locationName: locationName));
      }


    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }
}
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:geocoding/geocoding.dart' as Geocoding;
// import 'package:location/location.dart';
// import 'package:winpark/blocks/location/location_services_event.dart';
// import 'package:winpark/blocks/location/location_services_state.dart';
//
// class LocationServiceBloc
//     extends Bloc<LocationServiceEvent, LocationServiceState> {
//   final Location _location = Location();
//
//   // Add a flag to mock the location
//   final bool mockLocation = true; // Set this to true for mock locations
//
//   LocationServiceBloc() : super(LocationInitial()) {
//     on<RequestLocationPermission>(_onRequestLocationPermission);
//     on<EnableLocationService>(_onEnableLocationService);
//     on<GetLocation>(_onGetLocation);
//   }
//
//   Future<void> _onRequestLocationPermission(RequestLocationPermission event,
//       Emitter<LocationServiceState> emit) async {
//     final hasPermission = await _location.hasPermission();
//     if (hasPermission == PermissionStatus.granted) {
//       emit(LocationPermissionGranted());
//       print('Location permission granted');
//     } else {
//       final permissionResult = await _location.requestPermission();
//       if (permissionResult == PermissionStatus.granted) {
//         emit(LocationPermissionGranted());
//         print('Location permission granted');
//       } else {
//         emit(LocationPermissionDenied());
//         print('Permission denied');
//       }
//     }
//     print("Loading");
//   }
//
//   Future<void> _onEnableLocationService(
//       EnableLocationService event, Emitter<LocationServiceState> emit) async {
//     final serviceEnabled = await _location.serviceEnabled();
//     if (serviceEnabled) {
//       emit(LocationServiceEnabled());
//       print('Location service enabled');
//     } else {
//       final serviceRequestResult = await _location.requestService();
//       if (serviceRequestResult) {
//         emit(LocationServiceEnabled());
//       } else {
//         emit(LocationServiceDisabled());
//       }
//     }
//   }
//
//   Future<void> _onGetLocation(
//       GetLocation event, Emitter<LocationServiceState> emit) async {
//     try {
//       LocationData locationData;
//
//       if (mockLocation) {
//         // Mocked location
//         locationData = LocationData.fromMap({
//           'latitude': 37.7749, // Latitude of San Francisco (Mocked)
//           'longitude': -122.4194, // Longitude of San Francisco (Mocked)
//           'accuracy': 5.0,
//           'altitude': 0.0,
//           'speed': 0.0,
//           'heading': 0.0,
//         });
//       } else {
//         // Get real location from the device
//         locationData = await _location.getLocation();
//       }
//
//       List<Geocoding.Placemark> placemarks = await Geocoding.placemarkFromCoordinates(
//         locationData.latitude!,
//         locationData.longitude!,
//       );
//
//       print('Location: ${locationData.latitude}, ${locationData.longitude}');
//
//       String locationName = 'Unknown location';
//       if (placemarks.isNotEmpty) {
//         Geocoding.Placemark placemark = placemarks.first;
//         locationName = placemark.name ?? locationName;
//       }
//
//       emit(LocationLoaded(
//         latitude: locationData.latitude!,
//         longitude: locationData.longitude!,
//         locationData: locationData,
//         locationName: locationName,
//       ));
//     } catch (e) {
//       emit(LocationError(e.toString()));
//     }
//   }
// }
