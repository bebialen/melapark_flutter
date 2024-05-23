import 'dart:io';

import 'package:dio/dio.dart';

import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/post/sendOtp_model.dart';
import '../../widgets/shared_pref_helper.dart';
import '../sendOtp_repository.dart';

class SendOtpRepositoryImpl implements SendOtpRepository {
  final BookingsService _SendOtpApiService;

  SendOtpRepositoryImpl(this._SendOtpApiService);
  @override
  Future<DataState<SendOtpResponse>> sendOtp(String?phone) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse = await _SendOtpApiService.sendOtp(token: token,phone: phone);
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