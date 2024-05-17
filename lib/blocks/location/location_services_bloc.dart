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
    if (hasPermission == PermissionStatus.granted) {
      emit(LocationPermissionGranted());
    } else {
      final permissionResult = await _location.requestPermission();
      if (permissionResult == PermissionStatus.granted) {
        emit(LocationPermissionGranted());
      } else {
        emit(LocationPermissionDenied());
      }
    }
  }

  Future<void> _onEnableLocationService(
      EnableLocationService event, Emitter<LocationServiceState> emit) async {
    final serviceEnabled = await _location.serviceEnabled();
    if (serviceEnabled) {
      emit(LocationServiceEnabled());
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
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }
}
