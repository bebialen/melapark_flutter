import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/features/auth/domain/repository/auth_repository.dart';
import 'package:parkochi/models/google_register_response.dart';
import 'package:parkochi/models/post/LoginModel.dart';
import 'package:parkochi/models/post/RegisterModel.dart';
import 'package:parkochi/models/post/VerifyOtpModel.dart';
import 'package:parkochi/models/verify_otp_response.dart';

class AuthenticationUseCase {
  final AuthenticationRepository _authenticationRepository;

  AuthenticationUseCase(this._authenticationRepository);

  Future<DataState<LoginModel>> loginUser(String? phone) {
    return _authenticationRepository.loginUser(phone);
  }

  Future<DataState<LoginModel>> logoutUser() {
    return _authenticationRepository.logoutUser();
  }

  Future<DataState<RegisterModel>> registerUser(
      String? phone, String? name, String? email) {
    return _authenticationRepository.registerUser(phone, name, email);
  }

  Future<DataState<VerifyOtpResponse>> verifyOtp(String? phone, String? otp) {
    return _authenticationRepository.verifyOtp(phone, otp);
  }

  Future<DataState<GoogleRegisterResponse>> registerGoogleUser(
      String profileId, String name, String email, String image) {
    return _authenticationRepository.registerGoogleUser(
        profileId, name, email, image);
  }
}
