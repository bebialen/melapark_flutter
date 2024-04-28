import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/auth/data/models/LoginModel.dart';
import 'package:winpark/features/auth/data/models/RegisterModel.dart';
import 'package:winpark/features/auth/data/models/VerifyOtpModel.dart';
import 'package:winpark/features/auth/domain/usecases/auth_usecase.dart';

part 'auth_state.dart';
part 'auth_event.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationUseCase _authenticationUseCase;

  AuthenticationBloc(this._authenticationUseCase)
      : super(const AuthStateInit()) {
    on<LoginEvent>(onLogin);

    on<UserRegisterEvent>(onRegister);

    on<OtpVerifyEvent>(onVerifyOtp);

    on<CheckAuth> ((event, emit) {});

    on<LogoutEvent> ((event, emit) {});
  }

  void onLogin(LoginEvent event, Emitter<AuthenticationState> emit) async {
    try {
      emit(const AuthStateInit());

      final dataState = await _authenticationUseCase.loginUser(event.phone);

      if (dataState is DataSuccess) {
        emit(AuthLoggedIn(dataState.data!));
      } else if (dataState is DataFailed) {
        emit(AuthError(dataState.error!));
      }
    } catch (e) {
      emit(const AuthError('An error occurred during login.'));
    }
  }

  void onRegister(UserRegisterEvent event, Emitter<AuthenticationState> emit) async {
    try {
      emit(const AuthStateInit());

      final dataState = await _authenticationUseCase.registerUser(event.phone, event.name, event.email);

      if (dataState is DataSuccess) {
        emit(AuthRegistered(dataState.data!));
      } else if (dataState is DataFailed) {
        emit(AuthError(dataState.error!));
      }
    } catch (e) {
      emit(const AuthError('An error occurred during register.'));
    }
  }

  void onVerifyOtp(OtpVerifyEvent event, Emitter<AuthenticationState> emit) async {
    try {
      emit(const AuthStateInit());

      final dataState = await _authenticationUseCase.verifyOtp(event.phone, event.otp);

      if (dataState is DataSuccess) {
        emit(AuthOtpVerified(dataState.data!));
      } else if (dataState is DataFailed) {
        emit(AuthError(dataState.error!));
      }
    } catch (e) {
      emit(const AuthError('An error occurred during verification.'));
    }
  }
}
