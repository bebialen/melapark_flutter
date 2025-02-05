import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_event.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/features/auth/domain/usecases/auth_usecase.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final AuthenticationUseCase _authenticationUseCase;

  VerifyOtpBloc(this._authenticationUseCase) : super(const VerifyOtpInit()) {
    on<OtpVerifyEvent>(onVerifyOtp);
  }

  void onVerifyOtp(OtpVerifyEvent event, Emitter<VerifyOtpState> emit) async {
    try {
      emit(const VerifyOtpInit());
      final dataState =
          await _authenticationUseCase.verifyOtp(event.phone, event.otp);

      if (dataState is DataSuccess) {
        if (dataState.data!.authToken != null) {
          emit(OtpVerified(dataState.data!));
          SharedPreferencesHelper.saveLoginToken(dataState.data!.authToken);
        } else {
          emit(OtpVerificationFailed());
        }
      } else if (dataState is DataFailed) {
        emit(OtpVerificationFailed());
      }
    } catch (e) {
      emit(OtpVerificationFailed());
      // emit(AuthError(DioException(
      //     requestOptions: RequestOptions(path: ''),
      //     error: 'An error occurred during app verifying otp.')));
    }
  }
}
