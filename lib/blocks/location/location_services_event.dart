import 'package:equatable/equatable.dart';

abstract class LocationServiceEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CheckLocationServiceEvent extends LocationServiceEvent {
  // Since there are no additional properties, we can leave the class empty.
  // Equatable will use the base implementation of 'props' which returns an empty list.
}

// Add a new event class for requesting current location
class RequestCurrentLocationEvent extends LocationServiceEvent {}
