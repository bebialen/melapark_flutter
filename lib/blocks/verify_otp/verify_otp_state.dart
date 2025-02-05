import 'package:dio/dio.dart';
import 'package:parkochi/models/verify_otp_response.dart';

abstract class VerifyOtpState {
  final VerifyOtpResponse? verifyOtpModel;
  final DioException? error;
  const VerifyOtpState({this.verifyOtpModel, this.error});
}

class VerifyOtpInit extends VerifyOtpState {
  const VerifyOtpInit();
}

class OtpVerified extends VerifyOtpState {
  final VerifyOtpResponse state;

  const OtpVerified(this.state);
}

class OtpVerificationFailed extends VerifyOtpState {}
