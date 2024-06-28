import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_event.dart';
import 'package:winpark/blocks/sendOtp_bloc/sendOtp_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/post/sendOtp_model.dart';
import 'package:winpark/repository/sendOtp_repository.dart';
import '../../usecases/sendOtp_usecase.dart';





class RemoteSendOtpBloc extends Bloc<RemoteSendOtpEvent, RemoteSendOtpState>{

  late SendOtpResponse data;
  final SendOtpRepository _sendOtpRepository;

  RemoteSendOtpBloc(this._sendOtpRepository):super(SendOtpInitialState()){
    on<RemoteSendOtpEvent>((event, emit)async{
      if(event is OnChangePhone){
        emit(RemoteSendOtpLoading());
        await Future.delayed(const Duration(seconds: 3), ()async{
          data = (await _sendOtpRepository.sendOtp(event.phone)) as SendOtpResponse;
          emit(RemoteSendOtpDone(data));
        });

      }
    })

  }



}
// class RemoteSendOtpBloc extends Bloc<RemoteSendOtpEvent, RemoteSendOtpState> {
//   String? phone;
//
//   final SendOtpUsecase _sendOtpUsecase;
//
//   RemoteSendOtpBloc(this._sendOtpUsecase) : super(const RemoteSendOtpLoading()) {
//     on<SendOtpEvent>(onSendOtp);
//     on<OnChangePhone>(onChangePhone);
//
//   }
//
//   void onChangePhone(OnChangePhone event,
//       Emitter<RemoteSendOtpState> emit) async {
//     phone = event.phone;
//   }
//
//
//      void onSendOtp(SendOtpEvent event,
//       Emitter<RemoteSendOtpState> emit) async {
//
//     final dataState = await _sendOtpUsecase.sendOtp(phone);
//     if (dataState is DataSuccess) {
//       if (state.sendOtpResponse?.logCodes[0].logCode==2092) {
//         // await Future<void>.delayed(const Duration(seconds: 1));
//         emit(RemoteSendOtpValidation());
//       } else {
//         emit(RemoteSendOtpDone(dataState.data!));
//       }
//
//     }
//     else if (dataState is DataFailed) {
//       print('--data state error');
//       emit(RemoteSendOtpError(dataState.error!));
//     }
//   }
// }






