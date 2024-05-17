import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../usecases/request_location_service.dart';
import 'location_services_event.dart';
import 'location_services_state.dart';

class LocationServiceBloc
    extends Bloc<LocationServiceEvent, LocationServiceState> {
  final RequestLocationPermissionUseCase requestLocationPermissionUseCase;

  LocationServiceBloc(this.requestLocationPermissionUseCase)
      : super(LocationServiceInitialState()) {
    on<CheckLocationServiceEvent>((event, emit) async {
      Completer<bool> permissionCompleter = Completer<bool>();

      Permission.location
          .onDeniedCallback(() => false)
          .onGrantedCallback(() async {
        print("granteddd");
        bool locationServicesEnabled =
            await Geolocator.isLocationServiceEnabled();

        // If location services are not enabled, prompt the user to enable them
        if (!locationServicesEnabled) {
          await Geolocator.openLocationSettings();
          // Re-check location services status after opening settings
          locationServicesEnabled = await Geolocator.isLocationServiceEnabled();
        }
        if (locationServicesEnabled) {
          print("Location service enabled");
          emit(LocationServiceEnabledState());
        } else {
          print("Location service not enabled");
          emit(LocationServiceDisabledState());
        }
        // Complete the Completer
        permissionCompleter.complete(true);
      }).onLimitedCallback(() async {
        print("limited grant");
        bool locationServicesEnabled =
            await Geolocator.isLocationServiceEnabled();

        // If location services are not enabled, prompt the user to enable them
        if (!locationServicesEnabled) {
          await Geolocator.openLocationSettings();
          // Re-check location services status after opening settings
          locationServicesEnabled = await Geolocator.isLocationServiceEnabled();
        }
        if (locationServicesEnabled) {
          print("Location service enabled");
          emit(LocationServiceEnabledState());
        } else {
          print("Location service not enabled");
          emit(LocationServiceDisabledState());
        }
        // Complete the Completer
        permissionCompleter.complete(true);
      }).request();

      // Wait for the completion of the asynchronous operations
      bool isPermissionDone = await permissionCompleter.future;
      print("Permission is done: $isPermissionDone");
    });

    // Register handler for RequestCurrentLocationEvent
    on<RequestCurrentLocationEvent>((event, emit) async {
      final Position? currentLocation =
          await requestLocationPermissionUseCase.getCurrentLocation();
      emit(CurrentLocationState(currentLocation));
    });
  }
}
