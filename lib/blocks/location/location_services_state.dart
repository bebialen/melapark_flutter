import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';

abstract class LocationServiceState {
  final Position? currentLocation;
  LocationServiceState({this.currentLocation});
}

class LocationServiceInitialState extends LocationServiceState {
  LocationServiceInitialState();
}

class LocationServiceEnabledState extends LocationServiceState {
  LocationServiceEnabledState();
}

class LocationServiceDisabledState extends LocationServiceState {
  LocationServiceDisabledState();
}

class CurrentLocationState extends LocationServiceState {
  CurrentLocationState(Position? location) : super(currentLocation: location);
}
