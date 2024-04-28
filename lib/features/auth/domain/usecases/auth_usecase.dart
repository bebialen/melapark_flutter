import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/auth/data/models/LoginModel.dart';
import 'package:winpark/features/auth/data/models/RegisterModel.dart';
import 'package:winpark/features/auth/data/models/VerifyOtpModel.dart';
import 'package:winpark/features/auth/domain/repository/auth_repository.dart';

class AuthenticationUseCase {
  final AuthenticationRepository _authenticationRepository;

  AuthenticationUseCase(this._authenticationRepository);

  Future<DataState<LoginModel>> loginUser(String? phone) {
    return _authenticationRepository.loginUser(phone);
  }

  Future<DataState<RegisterModel>> registerUser(String? phone, String? name, String? email) {
    return _authenticationRepository.registerUser(phone, name, email);
  }

  Future<DataState<VerifyOtpModel>> verifyOtp(String? phone, String? otp) {
    return _authenticationRepository.verifyOtp(phone, otp);
  }
}
