import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/post/ChangeVehicleDetailsResponseModel.dart';
import 'package:winpark/models/post/sendOtp_model.dart';

import '../../models/post/savevehicledetails_response_model.dart';

abstract class RemoteSendOtpState extends Equatable {
  final SendOtpResponse? sendOtpResponse;
  final DioException? error;
  const RemoteSendOtpState({this.sendOtpResponse, this.error});

  @override
  List<Object?> get props => [sendOtpResponse, error];
}
class SendOtpInitialState extends RemoteSendOtpState{
  const SendOtpInitialState();

}
class RemoteSendOtpLoading extends RemoteSendOtpState {
  const RemoteSendOtpLoading();
}

class RemoteSendOtpDone extends RemoteSendOtpState {
  const RemoteSendOtpDone(
      SendOtpResponse sendOtpResponse)
      : super(sendOtpResponse: sendOtpResponse);
}

class RemoteSendOtpError extends RemoteSendOtpState {
  const RemoteSendOtpError(DioException error) : super(error: error);
}

class RemoteSendOtpValidation extends RemoteSendOtpState{
  const RemoteSendOtpValidation(): super();
}