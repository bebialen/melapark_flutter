import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/features/auth/domain/usecases/auth_usecase.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_event.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final AuthenticationUseCase _authenticationUseCase;

  RegistrationBloc(this._authenticationUseCase)
      : super(const RegistrationStateInit()) {
    on<UserRegisterEvent>(onRegister);
  }

  void onRegister(
      UserRegisterEvent event, Emitter<RegistrationState> emit) async {
    try {
      emit(const RegistrationStateInit());
      final dataState = await _authenticationUseCase.registerUser(
          event.phone, event.name, event.email);

      if (dataState is DataSuccess) {
        if (dataState.data?.response[0][0]['_logcode'] == 1001) {
          emit(const AuthRegisterAlreadyExist());
        } else {
          emit(AuthRegistered(dataState.data!));
        }
      } else if (dataState is DataFailed) {
        emit(RegistrationError(dataState.error!));

        if(dataState.error?.response!.statusCode == 429){
          emit(const MaxLoginAttemptsExceeded() );
      }else{
          emit(RegistrationError(dataState.error!));


        }
        }

    } catch (e) {
      emit(RegistrationError(DioException(
          requestOptions: RequestOptions(path: ''),
          error: 'An error occurred during app register.')));
    }
  }
}
