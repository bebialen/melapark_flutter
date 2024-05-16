import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import '../../usecases/request_location_service.dart';
import 'location_services_event.dart';
import 'location_services_state.dart';

class LocationServiceBloc
    extends Bloc<LocationServiceEvent, LocationServiceState> {
  final RequestLocationPermissionUseCase requestLocationPermissionUseCase;

  LocationServiceBloc(this.requestLocationPermissionUseCase)
      : super(LocationServiceInitialState()) {
    on<CheckLocationServiceEvent>((event, emit) async {
      final isLocationEnabled = await requestLocationPermissionUseCase();
      if (isLocationEnabled) {
        emit(LocationServiceEnabledState());
      } else {
        emit(LocationServiceDisabledState());
      }
    });

    // Register handler for RequestCurrentLocationEvent
    on<RequestCurrentLocationEvent>((event, emit) async {
      final Position? currentLocation =
          await requestLocationPermissionUseCase.getCurrentLocation();
      emit(CurrentLocationState(currentLocation));
    });
  }
}
