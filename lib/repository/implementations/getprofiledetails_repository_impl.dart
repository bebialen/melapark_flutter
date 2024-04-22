import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import '../getProfileDetails_repository.dart';

class GetProfileDetailsRepositoryImpl implements GetProfileDetailsRepository {
  final BookingsService _GetProfileDetailsApiService;
  GetProfileDetailsRepositoryImpl(this._GetProfileDetailsApiService);
  @override
  Future<DataState<List<GetProfileDetailsModel>>> getProfileDetails() async {
    try {
      final httpResponse =
          await _GetProfileDetailsApiService.getProfileDetails(token: Token);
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
