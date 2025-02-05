import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:parkochi/blocks/connectivity/connectivity_event.dart';
import 'package:parkochi/blocks/connectivity/connectivity_state.dart';

class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  final Connectivity _connectivity;
  late Timer _timer;

  ConnectivityBloc(this._connectivity) : super(ConnectivityInitial()) {
    on<ConnectivityChanged>(_onConnectivityChanged);
    on<CheckInternet>(_onCheckInternet);

    _connectivity.onConnectivityChanged.listen((connectivityResult) {
      add(ConnectivityChanged(connectivityResult));
    });

    _initConnectivity();
   // _startPeriodicInternetCheck();
  }

  Future<void> _initConnectivity() async {
    List<ConnectivityResult> result = [ConnectivityResult.none];
    try {
      result = await _connectivity.checkConnectivity();
    } catch (e) {
      // Handle error
    }
    add(ConnectivityChanged(result));
  }

  void _startPeriodicInternetCheck() {
    _timer = Timer.periodic(Duration(seconds: 30), (timer) {
      add(CheckInternet());
    });
  }

  @override
  Future<void> close() {
    _timer.cancel();
    return super.close();
  }

  Future<void> _onConnectivityChanged(
      ConnectivityChanged event, Emitter<ConnectivityState> emit) async {
    await _checkInternetConnection(emit);
  }

  Future<void> _onCheckInternet(
      CheckInternet event, Emitter<ConnectivityState> emit) async {
    await _checkInternetConnection(emit);
  }

  Future<void> _checkInternetConnection(Emitter<ConnectivityState> emit) async {
    final hasInternet = await _hasInternetConnection();

    if (hasInternet) {
      emit(ConnectivitySuccess());
    } else {
      // Access the current state before emitting a new one
      final currentState = this.state;

      if (currentState is! ConnectivityFailure) {
        emit(ConnectivityFailure());
      }
    }
  }

  Future<bool> _hasInternetConnection() async {
    try {
      final response = await http.get(Uri.parse('https://www.google.com'));
      if (response.statusCode == 200) {
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }
}
