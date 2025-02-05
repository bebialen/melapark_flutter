import 'package:dio/dio.dart';
import 'package:parkochi/models/google_register_response.dart';

abstract class GoogleRegistrationState {
  final GoogleRegisterResponse? registerModel;
  final DioException? error;
  const GoogleRegistrationState({this.registerModel, this.error});
}

class GoogleRegistrationStateInit extends GoogleRegistrationState {
  const GoogleRegistrationStateInit();
}

class GoogleRegistrationStateLoading extends GoogleRegistrationState {
  const GoogleRegistrationStateLoading();
}

class GoogleRegistrationError extends GoogleRegistrationState {
  final DioException error;

  const GoogleRegistrationError(this.error);
}

class GoogleAuthRegistered extends GoogleRegistrationState {
  final GoogleRegisterResponse state;

  const GoogleAuthRegistered(this.state);
}
