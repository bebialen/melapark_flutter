import 'package:equatable/equatable.dart';

abstract class AuthenticationState extends Equatable {
  final bool? authenticated;
  final bool? loading;
  const AuthenticationState({this.authenticated, this.loading});

  @override
  List<Object> get props => [authenticated!];
}

class AuthStateLoading extends AuthenticationState {
  const AuthStateLoading() : super(loading: true);
}

class UserAuthenticated extends AuthenticationState {
  const UserAuthenticated() : super(authenticated: true, loading: false);
}

class UserNotAuthenticated extends AuthenticationState {
  const UserNotAuthenticated() : super(authenticated: false, loading: false);
}
