import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_event.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import '../../usecases/sendOtp_usecase.dart';


class RemoteSendOtpBloc extends Bloc<RemoteSendOtpEvent, RemoteSendOtpState> {
  String? phone;
  final SendOtpUsecase _sendOtpUsecase;
  RemoteSendOtpBloc(this._sendOtpUsecase) : super(const RemoteSendOtpLoading()) {
    on<SendOtpEvent>(onSendOtp);
    on<OnChangePhone>(onChangePhone);

  }
  void onChangePhone(OnChangePhone event,
      Emitter<RemoteSendOtpState> emit) async {
    phone = event.phone;
  }
  void onSendOtp(SendOtpEvent event,
      Emitter<RemoteSendOtpState> emit) async {
    final dataState = await _sendOtpUsecase.sendOtp(phone);
    if (dataState is DataSuccess) {
      emit(RemoteSendOtpLoading());
      if (state.sendOtpResponse?.logCodes[0].logCode==2092) {
        emit(RemoteSendOtpValidation());
      } else {
        emit(RemoteSendOtpDone(dataState.data!));
      }

    }
    else if (dataState is DataFailed) {
      emit(RemoteSendOtpError(dataState.error!));
    }
  }
}






