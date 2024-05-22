part of 'auth_block.dart';

abstract class AuthenticationEvent {}

class AppStarted extends AuthenticationEvent {}

class CheckAuth extends AuthenticationEvent {}

class LoginEvent extends AuthenticationEvent {
  final String phone;
  final Function callback;
  final Function errorCallback;

  LoginEvent(this.phone, this.callback, this.errorCallback);
}

class LogoutEvent extends AuthenticationEvent {}

class UserRegisterEvent extends AuthenticationEvent {
  final String phone;
  final String name;
  final String email;

  UserRegisterEvent(this.phone, this.name, this.email);
}

class OtpVerifyEvent extends AuthenticationEvent {
  final String phone;
  final String otp;

  OtpVerifyEvent(this.phone, this.otp);
}
