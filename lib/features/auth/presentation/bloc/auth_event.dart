part of 'auth_block.dart';

abstract class AuthenticationEvent {}

class AppStarted extends AuthenticationEvent {}

class CheckAuth extends AuthenticationEvent {}

class LoginEvent extends AuthenticationEvent {
  final String phone;

  LoginEvent(this.phone);
}

class LogoutEvent extends AuthenticationEvent {
  LogoutEvent();
}

class UserRegisterEvent extends AuthenticationEvent {
  final String phone;
  final String name;
  final String email;

  UserRegisterEvent(this.phone, this.name, this.email);
}
