abstract class LocationServiceEvent {
  const LocationServiceEvent();
}

class RequestLocationPermission extends LocationServiceEvent {}

class EnableLocationService extends LocationServiceEvent {}

class GetLocation extends LocationServiceEvent {

}
