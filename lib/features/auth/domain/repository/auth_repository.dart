import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/post/LoginModel.dart';
import 'package:winpark/models/post/RegisterModel.dart';
import 'package:winpark/models/post/VerifyOtpModel.dart';
import 'package:winpark/models/verify_otp_response.dart';

abstract class AuthenticationRepository {
  Future<DataState<LoginModel>> loginUser(String? phone);

  Future<DataState<RegisterModel>> registerUser(
      String? phone, String? name, String? email);

  Future<DataState<VerifyOtpResponse>> verifyOtp(String? phone, String? otp);
}
