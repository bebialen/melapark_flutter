import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/google_register_response.dart';
import 'package:parkochi/models/post/LoginModel.dart';
import 'package:parkochi/models/post/RegisterModel.dart';
import 'package:parkochi/models/post/VerifyOtpModel.dart';
import 'package:parkochi/models/verify_otp_response.dart';

abstract class AuthenticationRepository {
  Future<DataState<LoginModel>> loginUser(String? phone);

  Future<DataState<LoginModel>> logoutUser();

  Future<DataState<RegisterModel>> registerUser(
      String? phone, String? name, String? email);

  Future<DataState<VerifyOtpResponse>> verifyOtp(String? phone, String? otp);

  Future<DataState<GoogleRegisterResponse>> registerGoogleUser(
      String profileId, String name, String email, String image);
}
