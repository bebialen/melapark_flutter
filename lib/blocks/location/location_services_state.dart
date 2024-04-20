import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';

abstract class LocationServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LocationServiceInitialState extends LocationServiceState {}

class LocationServiceEnabledState extends LocationServiceState {}

class LocationServiceDisabledState extends LocationServiceState {}

// Define the CurrentLocationState
class CurrentLocationState extends LocationServiceState {
  final Position currentLocation;

  CurrentLocationState(this.currentLocation);

  @override
  List<Object?> get props => [currentLocation];
}
