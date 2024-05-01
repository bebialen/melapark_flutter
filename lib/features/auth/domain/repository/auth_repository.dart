import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/post/LoginModel.dart';
import 'package:winpark/models/post/RegisterModel.dart';
import 'package:winpark/models/post/VerifyOtpModel.dart';

abstract class AuthenticationRepository {
  Future<DataState<LoginModel>> loginUser(String? phone);

  Future<DataState<RegisterModel>> registerUser(String? phone, String? name, String? email);

  Future<DataState<VerifyOtpModel>> verifyOtp(String? phone, String? otp);
}