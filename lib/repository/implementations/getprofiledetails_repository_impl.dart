import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../getProfileDetails_repository.dart';

class GetProfileDetailsRepositoryImpl implements GetProfileDetailsRepository {
  final BookingsService _GetProfileDetailsApiService;
  GetProfileDetailsRepositoryImpl(this._GetProfileDetailsApiService);
  @override
  Future<DataState<ProfileResponse>> getProfileDetails() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse =
          await _GetProfileDetailsApiService.getProfileDetails(token: token);
      if (httpResponse.response.statusCode == HttpStatus.ok &&
          httpResponse.data.logCode.toString().endsWith('0')) {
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
