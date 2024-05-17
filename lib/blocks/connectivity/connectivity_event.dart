import 'package:connectivity_plus/connectivity_plus.dart';

abstract class ConnectivityEvent {
  const ConnectivityEvent();
}

class ConnectivityChanged extends ConnectivityEvent {
  final List<ConnectivityResult> connectivityResult;

  const ConnectivityChanged(this.connectivityResult);
}

class CheckInternet extends ConnectivityEvent {}
