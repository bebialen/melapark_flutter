import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/booking/data/data_sources/remote/bookings_api_service.dart';
import 'package:winpark/features/booking/data/models/bookings.dart';
import 'package:winpark/features/booking/domain/repository/bookings_repository.dart';

 

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsService _bookingsService;
  BookingsRepositoryImpl(this._bookingsService);
  @override
  Future<DataState<List<BookingsModel>>> getCurrentBookings() async {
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
}
