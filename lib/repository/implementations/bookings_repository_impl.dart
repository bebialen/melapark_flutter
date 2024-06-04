import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/pre_book_details.dart';
import 'package:winpark/models/pre_book_timing.dart';
import 'package:winpark/repository/bookings_repository.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsService _bookingsService;
  BookingsRepositoryImpl(this._bookingsService);
  @override
  Future<DataState<BookingDetailsApiResponse>> getCurrentBookings() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _bookingsService.getCurrentBookings(
        token: token,
      );
      print('$token');
      print('$token');
      print('$token');
      print('$token');
      debugPrint('$httpResponse');
      if (httpResponse.response.statusCode == HttpStatus.ok &&
          httpResponse.data.logCode.toString().endsWith('0') &&
          httpResponse.data.response[0][0]['_logmsg'] !=
              "Invalid entry in usr_getbookingdetails") {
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

  @override
  Future<DataState<PreBookDetailsApiResponse>> getPreBookDeatils(
      String parkingSpaceId) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _bookingsService.getPreBookDetails(
          token: token, parkingSpaceId: parkingSpaceId);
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

  @override
  Future<DataState<PrebookTimingApiResponse>> getPrebookTiming() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse = await _bookingsService.getPrebookTiming(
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
