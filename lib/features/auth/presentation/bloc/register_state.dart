import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/post/RegisterModel.dart';

abstract class RegistrationState extends Equatable {
  final RegisterModel? registerModel;
  final DioException? error;
  const RegistrationState({this.registerModel, this.error});

  @override
  List<Object?> get props => [registerModel, error];
}

class RegistrationStateInit extends RegistrationState {
  const RegistrationStateInit();
}

class RegistrationStateLoading extends RegistrationState {
  const RegistrationStateLoading();
}

class RegistrationError extends RegistrationState {
  final DioException error;

  const RegistrationError(this.error);
}
class MaxLoginAttemptsExceeded extends RegistrationState{
  const MaxLoginAttemptsExceeded();
}

class AuthRegistered extends RegistrationState {
  final RegisterModel state;

  const AuthRegistered(this.state);
}

class AuthRegisterAlreadyExist extends RegistrationState {
  const AuthRegisterAlreadyExist();
}
