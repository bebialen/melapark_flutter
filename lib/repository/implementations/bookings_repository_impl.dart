import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/pre_book_details.dart';
import 'package:winpark/models/pre_book_timing.dart';
import 'package:winpark/repository/bookings_repository.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsService _bookingsService;
  BookingsRepositoryImpl(this._bookingsService);
  @override
  Future<DataState<BookingDetailsApiResponse>> getCurrentBookings() async {
    try {
      final httpResponse = await _bookingsService.getCurrentBookings(
        token: tokenKey,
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

  @override
  Future<DataState<PreBookDetailsApiResponse>> getPreBookDeatils() async {
    try {
      final httpResponse = await _bookingsService.getPreBookDetails(
          token: tokenKey,
          parkingSpaceId: 'b17fa549-7146-11ed-b14c-06c1cd647290');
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

  @override
  Future<DataState<PrebookTimingApiResponse>> getPrebookTiming() async {
    try {
      final httpResponse = await _bookingsService.getPrebookTiming(
        token: tokenKey,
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
