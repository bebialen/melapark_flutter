import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart' as Geocoding;
import 'package:location/location.dart';
import 'package:parkochi/blocks/location/location_services_event.dart';
import 'package:parkochi/blocks/location/location_services_state.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocationServiceBloc
    extends Bloc<LocationServiceEvent, LocationServiceState> {
  final Location _location = Location();

  LocationServiceBloc() : super(LocationInitial()) {
    on<RequestLocationPermission>(_onRequestLocationPermission);
    on<EnableLocationService>(_onEnableLocationService);
    on<GetLocation>(_onGetLocation);
  }

  final FlutterSecureStorage secureStorage = FlutterSecureStorage();

  Future<void> _onRequestLocationPermission(
      RequestLocationPermission event, Emitter<LocationServiceState> emit) async {
    String? hasAskedBefore = await secureStorage.read(key: 'location_permission_requested');
    if (hasAskedBefore == 'true') {
      final hasPermission = await _location.hasPermission();
      if (hasPermission == PermissionStatus.granted) {
        emit(LocationPermissionGranted());
      } else {
        emit(LocationPermissionDenied());
      }
      return;
    }
    final permissionResult = await _location.requestPermission();
    await secureStorage.write(key: 'location_permission_requested', value: 'true');

    if (permissionResult == PermissionStatus.granted) {
      emit(LocationPermissionGranted());
    } else {
      emit(LocationPermissionDenied());
    }
  }

  Future<void> _onEnableLocationService(
      EnableLocationService event, Emitter<LocationServiceState> emit) async {
    final serviceEnabled = await _location.serviceEnabled();
    if (serviceEnabled) {
      emit(LocationServiceEnabled());
      print('permission LocationServiceEnabled');
      await Future.delayed(Duration(milliseconds: 100));
      add(GetLocation());
    }
    else {
      final serviceRequestResult = await _location.requestService();
      if (serviceRequestResult) {
        emit(LocationServiceEnabled());
        print('permission LocationServiceEnabled 1');
        await Future.delayed(Duration(milliseconds: 100));
        add(GetLocation());
      } else {
        emit(LocationServiceDisabled());
        print('permission LocationServiceDisabled');

      }
    }
  }

  Future<void> _onGetLocation(
      GetLocation event, Emitter<LocationServiceState> emit) async {
    print('im here in get location');
    try {
      final locationData = await _location.getLocation();
      List<Geocoding.Placemark> placemarks =
      await Geocoding.placemarkFromCoordinates(
        locationData.latitude!,
        locationData.longitude!,
      );
      print('im here in get location 2');
      String locationName = 'Unknown location';
      // Check if there are any placemarks.
      if (placemarks.isNotEmpty) {
        Geocoding.Placemark place = placemarks.first;
        bool isPlusCode(String? value) {
          return value != null && RegExp(r'^[A-Z0-9]+\+[A-Z0-9]+$').hasMatch(value);
        }

        // Prioritize a single best name (avoiding Plus Codes)
        if (place.locality != null && !isPlusCode(place.locality)) {
          locationName = place.locality!;
        } else if (place.subLocality != null && !isPlusCode(place.subLocality)) {
          locationName = place.subLocality!;
        } else if (place.administrativeArea != null) {
          locationName = place.administrativeArea!;
        } else if (place.country != null) {
          locationName = place.country!;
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