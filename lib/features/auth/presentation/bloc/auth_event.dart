part of 'auth_block.dart';

abstract class AuthenticationEvent {}

class AppStarted extends AuthenticationEvent {}

class CheckAuth extends AuthenticationEvent {}

class LoginEvent extends AuthenticationEvent {}

class LogoutEvent extends AuthenticationEvent {}
