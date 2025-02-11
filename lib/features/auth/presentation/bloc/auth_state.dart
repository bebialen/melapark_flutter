part of 'auth_block.dart';

abstract class AuthenticationState extends Equatable {
  final LoginModel? loginModel;
  final RegisterModel? registerModel;
  final VerifyOtpResponse? verifyOtpModel;
  final DioException? error;
  const AuthenticationState(
      {this.loginModel, this.registerModel, this.verifyOtpModel, this.error});

  @override
  List<Object?> get props => [loginModel, registerModel, verifyOtpModel, error];
}

class AuthStateInit extends AuthenticationState {
  const AuthStateInit();
}

class AuthStateLoading extends AuthenticationState {
  const AuthStateLoading();
}

class FirstTimeAppLogin extends AuthenticationState {
  const FirstTimeAppLogin();
}

class NotFirstTimeAppOpened extends AuthenticationState {
  const NotFirstTimeAppOpened();
}
class AfterSignedOut extends AuthenticationState {
  const AfterSignedOut();
}

class AuthLoggedIn extends AuthenticationState {
  final LoginModel state;

  const AuthLoggedIn(this.state);
}

class AuthError extends AuthenticationState {
  final DioException error;

  const AuthError(this.error);
}

class AuthLogInFailed extends AuthenticationState {}

class AuthRegistered extends AuthenticationState {
  final RegisterModel state;

  const AuthRegistered(this.state);
}

class AuthRegisteredFailed extends AuthenticationState {}

class AuthOtpVerified extends AuthenticationState {
  final VerifyOtpResponse state;

  const AuthOtpVerified(this.state);
}

class AuthOtpVerificationFailed extends AuthenticationState {}

class UserAuthenticated extends AuthenticationState {
  const UserAuthenticated();
}

class UserNotAuthenticated extends AuthenticationState {
  const UserNotAuthenticated();
}

class SendOtpSuccess extends AuthenticationState {
  const SendOtpSuccess();
}

class SendOtpFailed extends AuthenticationState {
  const SendOtpFailed();
}

class MaxLoginAttemptsExceeded extends AuthenticationState{
  const MaxLoginAttemptsExceeded();
}

class NoUserExist extends AuthenticationState {
  const NoUserExist();
}
