part of 'auth_block.dart';

abstract class AuthenticationState extends Equatable {
  final bool? authenticated;
  final bool? loading;
  final bool? firsttime;
  const AuthenticationState({this.authenticated, this.loading, this.firsttime});

  @override
  List<Object> get props => [authenticated!];
}

class AuthStateInit extends AuthenticationState {
  const AuthStateInit() : super(loading: false);
}

class AuthStateLoading extends AuthenticationState {
  const AuthStateLoading() : super(loading: true);
}

class FirstTimeAppLogin extends AuthenticationState {
  const FirstTimeAppLogin() : super(authenticated: false, loading: false, firsttime: true);
}

class AuthLoggedIn extends AuthenticationState {
  final LoginModel state;

  const AuthLoggedIn(this.state);
}

class AuthError extends AuthenticationState {
  final dynamic error;

  const AuthError(this.error);
}

class AuthLogInFailed extends AuthenticationState {}

class AuthRegistered extends AuthenticationState {
  final RegisterModel state;

  const AuthRegistered(this.state);
}

class AuthRegisteredFailed extends AuthenticationState {}

class AuthOtpVerified extends AuthenticationState {
  final VerifyOtpModel state;

  const AuthOtpVerified(this.state);
}

class AuthOtpVerificationFailed extends AuthenticationState {}

class UserAuthenticated extends AuthenticationState {
  const UserAuthenticated() : super(authenticated: true, loading: false, firsttime: false);
}

class UserNotAuthenticated extends AuthenticationState {
  const UserNotAuthenticated() : super(authenticated: false, loading: false, firsttime: false);
}
