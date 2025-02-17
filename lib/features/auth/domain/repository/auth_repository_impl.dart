import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/core/crypto_helper.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/auth_data_source/auth_api_service.dart';
import 'package:parkochi/features/auth/domain/repository/auth_repository.dart';
import 'package:parkochi/models/google_register_response.dart';
import 'package:parkochi/models/post/LoginModel.dart';
import 'package:parkochi/models/post/RegisterModel.dart';
import 'package:parkochi/models/post/VerifyOtpModel.dart';
import 'package:parkochi/models/verify_otp_response.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final AuthenticationService authenticationService;
  // final CryptoHelper? cryptoHelper;

  AuthenticationRepositoryImpl(this.authenticationService);
  @override
  Future<DataState<LoginModel>> loginUser(String? phone) async {
    try {
      final httpResponse = await authenticationService.loginUser(
        phone: phone,
      );

      if (httpResponse.response.statusCode == HttpStatus.ok) {

        return DataSuccess(httpResponse.data);

      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<RegisterModel>> registerUser(
      String? phone, String? name, String? email) async {
    try {
      final httpResponse = await authenticationService.registerUser(
          phone: phone, name: name, email: email);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<VerifyOtpResponse>> verifyOtp(
      String? phone, String? otp) async {
    try {
      final httpResponse = await authenticationService.verifyOtp(
        phone: phone,
        otp: otp,
      );
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<GoogleRegisterResponse>> registerGoogleUser(
      String profileId, String name, String email, String image) async {
    try {
      final httpResponse = await authenticationService.registerGoogleUser(
          profileId: profileId,
          name: name,
          email: email,
          image: image,
          loginMethod: 1);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<LoginModel>> logoutUser() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await authenticationService.logoutUser(token:token);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
