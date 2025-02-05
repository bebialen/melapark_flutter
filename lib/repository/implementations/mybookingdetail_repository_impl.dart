import 'dart:io'; // Import the dart:io library

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/mybooking_detail_model.dart';
import 'package:parkochi/repository/mybookingdetail_repository.dart';

import '../../core/constants/notificationconstants.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../widgets/shared_pref_helper.dart';

class MyBookingDetailRepositoryImpl implements MyBookingDetailRepository {
  final BookingsService _bookingsService;

  MyBookingDetailRepositoryImpl(this._bookingsService);

  @override
  Future<DataState<MyBookingDetailApiResponse>> getMyBookingDetail(
      String bookingId) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _bookingsService.getMyBookingDetail(
        token: token,
        bookingid: bookingId,
      );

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
