import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/auth/domain/usecases/auth_usecase.dart';
import 'package:winpark/models/post/LoginModel.dart';
import 'package:winpark/models/post/RegisterModel.dart';
import 'package:winpark/models/post/VerifyOtpModel.dart';
import 'package:winpark/models/verify_otp_response.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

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

    on<OtpVerifyEvent>(onVerifyOtp);

    on<CheckAuth>((event, emit) {});

    on<LogoutEvent>((event, emit) async {
      await SharedPreferencesHelper.clearLoginToken();
      emit(const NotFirstTimeAppOpened());
    });
  }

  Future<void> onAppStarted(
      AppStarted event, Emitter<AuthenticationState> emit) async {
    try {
      bool acceptedTerms = await SharedPreferencesHelper.getTermsAccepted();
    //  String? token = await SharedPreferencesHelper.getLoginToken();
      String? token = '761a99d4-092d-11ef-a113-06c1cd647290';
      SharedPreferencesHelper.saveLoginToken(token);
      print('token value ${token}');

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
        print(dataState);
        // emit(AuthLoggedIn(dataState.data!));
        event.callback();
      } else if (dataState is DataFailed) {
        print(dataState);
        // emit(AuthError(dataState.error!));
      }
    } catch (e) {
      print(e);
      // emit(AuthError(DioException(
      //     requestOptions: RequestOptions(path: ''),
      //     error: 'An error occurred during app login.')));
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
      }
    } catch (e) {
      emit(AuthError(DioException(
          requestOptions: RequestOptions(path: ''),
          error: 'An error occurred during app register.')));
    }
  }

  void onVerifyOtp(
      OtpVerifyEvent event, Emitter<AuthenticationState> emit) async {
    try {
      // emit(const AuthStateInit());

      final dataState =
          await _authenticationUseCase.verifyOtp(event.phone, event.otp);

      if (dataState is DataSuccess) {
        if (dataState.data!.authToken != null) {
          emit(AuthOtpVerified(dataState.data!));
          SharedPreferencesHelper.saveLoginToken(dataState.data!.authToken);
        }
      } else if (dataState is DataFailed) {
        // emit(AuthError(dataState.error!));
      }
    } catch (e) {
      // emit(AuthError(DioException(
      //     requestOptions: RequestOptions(path: ''),
      //     error: 'An error occurred during app verifying otp.')));
    }
  }
}
