import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/features/auth/domain/usecases/auth_usecase.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_event.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_state.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

class GoogleRegistrationBloc
    extends Bloc<GoogleRegisterEvent, GoogleRegistrationState> {
  final AuthenticationUseCase _authenticationUseCase;

  GoogleRegistrationBloc(this._authenticationUseCase)
      : super(const GoogleRegistrationStateInit()) {
    on<GoogleUserRegisterEvent>(onRegister);
  }

  void onRegister(GoogleUserRegisterEvent event,
      Emitter<GoogleRegistrationState> emit) async {
    try {
      emit(const GoogleRegistrationStateLoading());
      final dataState = await _authenticationUseCase.registerGoogleUser(
          event.profileId, event.name, event.email, event.image);

      if (dataState is DataSuccess) {
        SharedPreferencesHelper.saveLoginToken(dataState.data!.authToken);
        emit(GoogleAuthRegistered(dataState.data!));
      } else if (dataState is DataFailed) {
        emit(GoogleRegistrationError(dataState.error!));
      }
    } catch (e) {
      emit(GoogleRegistrationError(DioException(
          requestOptions: RequestOptions(path: ''),
          error: 'An error occurred during app register.')));
    }
  }
}
