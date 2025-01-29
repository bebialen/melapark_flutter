import 'package:location/location.dart';

abstract class LocationServiceState {
  final String? locationName;
  final double? latitude;
  final double? longitude;
  final LocationData? locationData;
  final String? error;

  const LocationServiceState({
    this.locationName,
    this.latitude,
    this.longitude,
    this.locationData,
    this.error,
  });

  @override
  List<Object?> get props => [
        locationName,
        latitude,
        longitude,
        locationData,
        error,
      ];
}

class LocationInitial extends LocationServiceState {}

class LocationPermissionGranted extends LocationServiceState {}

class LocationPermissionDenied extends LocationServiceState {}

class LocationServiceEnabled extends LocationServiceState {}

class LocationServiceDisabled extends LocationServiceState {


}

class LocationLoaded extends LocationServiceState {
  const LocationLoaded({
    required double latitude,
    required double longitude,
    String? locationName,
    LocationData? locationData,
  }) : super(
          latitude: latitude,
          longitude: longitude,
          locationName: locationName,
          locationData: locationData,
        );
}

class LocationError extends LocationServiceState {
  const LocationError(String error) : super(error: error);
}
