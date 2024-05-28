import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

import '../../data_sources/bookings_api_service.dart';

import '../verifyOrgEmail_repository.dart';

class VerifyOrgEmailRepositoryImpl implements VerifyOrgEmailRepository {
  final BookingsService _verifyorgemailservice;
  VerifyOrgEmailRepositoryImpl(this._verifyorgemailservice);
  @override
  Future<DataState<VerifyOrgEmailApiResponse>>verifyOrgEmailDetails(
      String Id) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse = await _verifyorgemailservice.verifyOrgEmail(
        token: token,
        id: Id,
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
}
