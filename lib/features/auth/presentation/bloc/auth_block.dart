import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_state.dart';
part 'auth_event.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {

  AuthenticationBloc() : super(const AuthStateInit()) {
    on<AppStarted>((event, emit)  {
      emit(const FirstTimeAppLogin());
    });

    on<CheckAuth> ((event, emit) {});

    on<LoginEvent> ((event, emit) {});

    on<LogoutEvent> ((event, emit) {});
  }
}
