import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_event.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/savevehicledetails.dart';
import '../../usecases/sendOtp_usecase.dart';
import '../../usecases/updatePhoneNumber_usecase.dart';

class RemoteSendOtpBloc
    extends Bloc<RemoteSendOtpEvent, RemoteSendOtpState> {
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
      emit(RemoteSendOtpDone(dataState.data!));
    }
    if (dataState is DataSuccess) {
      emit(RemoteSendOtpLoading());
      print('--data state loading');
      print(dataState);

    }
    if (dataState is DataFailed) {
      print('--data state error');
      emit(RemoteSendOtpError(dataState.error!));
    }
  }
}






