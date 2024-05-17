import 'package:equatable/equatable.dart';

abstract class ConnectivityState {
  const ConnectivityState();
}

class ConnectivityInitial extends ConnectivityState {}

class ConnectivitySuccess extends ConnectivityState {}

class ConnectivityFailure extends ConnectivityState {}
