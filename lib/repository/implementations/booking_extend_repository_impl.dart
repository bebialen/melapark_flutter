import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/extend_book_details.dart';
import '../../widgets/shared_pref_helper.dart';
import '../booking_extend_repository.dart';

class BookingExtendRepositoryImpl implements BookingExtendRepository {
  final BookingsService _bookingsService;

  BookingExtendRepositoryImpl(this._bookingsService);

  @override
  Future<DataState<ExtendBookDetailsApiResponse>> extendBookings(
      String? bookingid) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _bookingsService.extendBookings(
          token: token,
          bookingid:bookingid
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