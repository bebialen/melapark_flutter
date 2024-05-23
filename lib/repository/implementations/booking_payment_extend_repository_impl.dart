

import 'dart:io';

import 'package:dio/dio.dart';

import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/post/BookingExtendCancel.dart';
import '../../models/post/BookingExtendConfirm.dart';
import '../../models/post/BookingExtendStarted.dart';
import '../../widgets/shared_pref_helper.dart';
import '../booking_payment_extend_repository.dart';

class BookingPaymentExtendRepositoryImplementation extends BookingPaymentExtendRepository {
  final BookingsService bookingsService;
  BookingPaymentExtendRepositoryImplementation(this.bookingsService);

  @override
  Future<DataState<BookingExtendStartedApiResponse>> bookingExtendStarted(
      String? bookingid,
      String? duration,
      String? amount) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await bookingsService.bookingExtendStarted(
          token: token,
          bookingid: bookingid,
          duration: duration,
          amount: amount);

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

  @override
  Future<DataState<BookingExtendCancelApiResponse>> bookingExtendCancel(
      String? bookingid, String? paymentid, String? duration) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await bookingsService.bookingExtendCancel(
          token: token,
          bookingid: bookingid,
          paymentid: paymentid,
          duration: duration);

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

  @override
  Future<DataState<BookingExtendConfirmApiResponse>> bookingExtendConfirm(String? bookingid,
      String? razorpayid, int? paymentid, String? duration,String? paytype) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await bookingsService.bookingExtendConfirm(
        token: token,
        bookingid: bookingid,
        razorpayid: razorpayid,
        paymentid: paymentid,
        duration: duration,
        paytype:paytype);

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