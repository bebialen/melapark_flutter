import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/features/auth/domain/usecases/auth_usecase.dart';
import 'package:parkochi/injection_container.dart';
import 'package:parkochi/models/post/LoginModel.dart';
import 'package:parkochi/models/post/RegisterModel.dart';
import 'package:parkochi/models/verify_otp_response.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

part 'auth_state.dart';
part 'auth_event.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationUseCase _authenticationUseCase;

  AuthenticationBloc(this._authenticationUseCase)
      : super(const AuthStateInit()) {
    on<AppStarted>(onAppStarted);

    on<LoginEvent>(onLogin);

    on<UserRegisterEvent>(onRegister);

    on<CheckAuth>((event, emit) {});

    on<LogoutEvent>((event, emit) async {
      await onLogout(event, emit);
    });

  }

  Future<void> onAppStarted(
      AppStarted event, Emitter<AuthenticationState> emit) async {
    try {
      bool acceptedTerms = await SharedPreferencesHelper.getTermsAccepted();
      String? token = await SharedPreferencesHelper.getLoginToken();

      if (token != null && acceptedTerms) {
        emit(const AuthStateInit());
        emit(const UserAuthenticated());
      } else if (token == null && acceptedTerms) {
        emit(const AuthStateInit());
        emit(const NotFirstTimeAppOpened());
      } else if (token == null && !acceptedTerms) {
        emit(const AuthStateInit());
        emit(const FirstTimeAppLogin());
      }
      Future.delayed(const Duration(milliseconds: 300), () {
        FlutterNativeSplash.remove();
      });
    } catch (e) {
      // Error occurred
      emit(AuthError(DioException(
          requestOptions: RequestOptions(path: ''),
          error: 'An error occurred during app startup.')));
    }
  }

  void onLogin(LoginEvent event, Emitter<AuthenticationState> emit) async {
    try {
      // emit(const AuthStateInit());
      final dataState = await _authenticationUseCase.loginUser(event.phone);

      if (dataState is DataSuccess) {
        // emit(AppStarted());
        // emit(AuthLoggedIn(dataState.data!));
        print("Logout Logout is ${dataState.data?.response[0][0]}");
        if (dataState.data?.response[0][0]['_logcode'] == 1031) {
          emit(const NoUserExist());
        } else if(dataState.data?.response[0][0]['_logcode'] == 1030) {
          emit(const SendOtpSuccess());
        }
      } else if (dataState is DataFailed) {
        print("data failed ...");
        emit(const SendOtpFailed());

        if(dataState.error?.response!.statusCode == 429){
          emit(const MaxLoginAttemptsExceeded() );

        }else{
          emit(const SendOtpFailed());
        }
      }
    } catch (e) {
      print("data failed ${e}");
      emit(const SendOtpFailed());
      // emit(AuthError(DioException(
      //     requestOptions: RequestOptions(path: ''),
      //     error: 'An error occurred during app login.')));
    }
  }

  Future<void> onLogout(LogoutEvent event, Emitter<AuthenticationState> emit) async {
    try {
      final dataState = await _authenticationUseCase.logoutUser();
      print("the logout logcode is ${dataState.data?.response[0][0]}");
      if (dataState is DataSuccess) {
        if (dataState.data?.response[0][0]['_logcode'] == 6021) {
          await SharedPreferencesHelper.clearLoginToken();
          emit(const NotFirstTimeAppOpened());
          emit(const AuthStateInit());
        } else if (dataState.data?.response[0][0]['_logcode'] == 6020) {

          SharedPreferencesHelper.clearLoginToken();
          emit(const NotFirstTimeAppOpened());
          emit(const AfterSignedOut());
        }
      } else if (dataState is DataFailed) {
        print('Logout failed: ${dataState.error}');
      }
    } catch (e) {
      print('Error in logout: $e');
    }
  }

  void onRegister(
      UserRegisterEvent event, Emitter<AuthenticationState> emit) async {
    try {
      emit(const AuthStateInit());

      final dataState = await _authenticationUseCase.registerUser(
          event.phone, event.name, event.email);

      if (dataState is DataSuccess) {
        emit(AuthRegistered(dataState.data!));
      } else if (dataState is DataFailed) {
        emit(AuthError(dataState.error!));
        if(dataState.error?.response!.statusCode == 429){
          emit(const MaxLoginAttemptsExceeded() );

        }else{
          emit(AuthError(dataState.error!));

        }
      }
    } catch (e) {
      emit(AuthError(DioException(
          requestOptions: RequestOptions(path: ''),
          error: 'An error occurred during app register.')));
    }
  }
}
