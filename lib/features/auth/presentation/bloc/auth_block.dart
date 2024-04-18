import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_event.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc(super.initialState);
}
