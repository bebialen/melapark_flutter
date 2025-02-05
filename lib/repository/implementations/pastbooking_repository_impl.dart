import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:parkochi/core/constants/constants.dart';
import 'package:parkochi/core/resources/data_state.dart';

import '../../data_sources/bookings_api_service.dart';
import '../../models/pastbooking_model.dart';
import '../../widgets/shared_pref_helper.dart';
import '../pastbooking_repository.dart';

class PastBookingsRepositoryImpl implements PastBookingsRepository {
  final BookingsService _pastbookingsService;
  PastBookingsRepositoryImpl(this._pastbookingsService);
  @override
  Future<DataState<PastBookingDetailsApiResponse>> getPastBookings() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _pastbookingsService.getPastBookings(
        token: token,
      );
      debugPrint('$httpResponse');
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        debugPrint('${DataSuccess(httpResponse.data)}');
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      debugPrint('DioException: $e');
      return DataFailed(e);
    }
  }
}
