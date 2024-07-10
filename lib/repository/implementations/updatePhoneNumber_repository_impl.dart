import 'package:dio/dio.dart';
import 'dart:io';
import 'package:winpark/models/post/updatePhoneNumber_model.dart';
import 'package:winpark/repository/UpdatePhoneNumber_repository.dart';

import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/post/sendOtp_model.dart';
import '../../widgets/shared_pref_helper.dart';




class UpdatePhoneNumberRepositoryImpl implements UpdatePhoneNumberRepository {
  final BookingsService _UpdatePhoneNumberApiService;

  UpdatePhoneNumberRepositoryImpl(this._UpdatePhoneNumberApiService);
  @override
  Future<DataState<UpdatePhoneNumberResponse>> updatePhoneNumber(String?phoneNumber, String?otp) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      print('---print-------------|the token is ${token}|-----------------');
      final httpResponse = await _UpdatePhoneNumberApiService.updatePhoneNumber(token: token,phoneNumber: phoneNumber, otp: otp);
      if (httpResponse.response.statusCode ==HttpStatus.ok) {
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