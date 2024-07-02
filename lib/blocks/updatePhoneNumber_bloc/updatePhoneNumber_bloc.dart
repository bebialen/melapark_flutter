import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_event.dart';
import 'package:winpark/blocks/updatePhoneNumber_bloc/updatePhoneNumber_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/updatePhoneNumber_usecase.dart';

class RemoteUpdatePhoneNumberBloc
    extends Bloc<RemoteUpdatePhoneNumberEvent, RemoteUpdatePhoneNumberState> {
  String? phoneNumber;
  String? otp;

  final UpdatePhoneNumberUsecase _updatePhoneNumberUseCase;

  RemoteUpdatePhoneNumberBloc(this._updatePhoneNumberUseCase)
      : super(const RemoteUpdatePhoneNumberLoading()) {
    on<UpdatePhoneNumberEvent>(onUpdatePhoneNumber);
    on<OnChangePhoneNumber>(onChangePhoneNumber);
    on<OnChangeOtp>(onChangeOtp);}

  void onChangePhoneNumber(OnChangePhoneNumber event,
      Emitter<RemoteUpdatePhoneNumberState> emit) async {
    phoneNumber = event.phoneNumber;
    // print('phonenumber-----${phoneNumber}');
  }


  void onChangeOtp(OnChangeOtp event,
      Emitter<RemoteUpdatePhoneNumberState> emit) async {
    otp= event.otp;
    // print('otp-----${otp}');
  }




  void onUpdatePhoneNumber(UpdatePhoneNumberEvent event, Emitter<RemoteUpdatePhoneNumberState> emit) async {
    // print('onUpdatePhoneNumber--${phoneNumber}---otp:${otp}');
    final dataState = await _updatePhoneNumberUseCase.updatePhoneNumber(phoneNumber, otp);
    if (dataState is DataSuccess) {
      if (dataState.data?.response[0][0]['_logcode'] == 3002) {
        emit(RemoteUpdatePhoneNumberValidation());
      } else {
        emit(RemoteUpdatePhoneNumberDone(dataState.data!));
      }
    }
    // if (dataState.data.logCodes.||dataState.data==''){
    //   emit(SaveVehicleDetailsNullError('The Fields are empty'));
    //   print('--data state null');
    //   print(dataState);
    // }
    else if (dataState is DataFailed) {
      print('--data state error');
      emit(RemoteUpdatePhoneNumberError(dataState.error!));
    }
  }
}






