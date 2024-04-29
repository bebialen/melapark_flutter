import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/auth/data/models/LoginModel.dart';
import 'package:winpark/features/auth/data/models/RegisterModel.dart';
import 'package:winpark/features/auth/data/models/VerifyOtpModel.dart';

abstract class AuthenticationRepository {
  Future<DataState<LoginModel>> loginUser(String? phone);

  Future<DataState<RegisterModel>> registerUser(String? phone, String? name, String? email);

  Future<DataState<VerifyOtpModel>> verifyOtp(String? phone, String? otp);
}