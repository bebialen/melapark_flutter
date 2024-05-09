
// import 'dart:html';
//
// import 'package:dio/dio.dart';
// import 'package:winpark/core/resources/data_state.dart';
// import 'package:winpark/models/post/BookingStartedModel.dart';
// import 'package:winpark/repository/Booking_payment_repository.dart';
//
// import '../../data_sources/bookings_api_service.dart';
//
// class BookingPaymentRepositoryImplementation extends BookingPaymentRepository {
//   final BookingsService bookingsService;
//   BookingPaymentRepositoryImplementation(this.bookingsService);
//
//   @override
//   Future<DataState<BookingStartedModel>> bookingStarted(
//       String? token,
//       String? parkingid,
//       String? vehid,
//       String? bookingdate,
//       String? bookingtime,
//       String duration,
//       String amount) async {
//     try {
//
//       final httpResponse = await bookingsService.bookingStarted(
//         token: token,parkingid: parkingid,vehid: vehid,bookingdate: bookingdate,bookingtime: bookingtime,duration: duration,amount: amount);
//
//           if(httpResponse.response.statusCode == HttpStatus.ok){
//             return DataSuccess(httpResponse.data);
//           }else {
//             return DataFailed(DioException(
//                 error: httpResponse.response.statusMessage,
//                 requestOptions: httpResponse.response.requestOptions,
//                 response: httpResponse.response,
//                 type: DioExceptionType.badResponse));
//           }
//     } on DioException catch (e) {
//       return DataFailed(e);
//     }
//   }
//
// }

import 'dart:io' if (dart.library.html) 'dart:html';

import 'package:dio/dio.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/post/BookingCancelModel.dart';
import 'package:winpark/models/post/BookingConfirmModel.dart';
import 'package:winpark/models/post/BookingStartedModel.dart';
import 'package:winpark/repository/Booking_payment_repository.dart';

import '../../data_sources/bookings_api_service.dart';

class BookingPaymentRepositoryImplementation extends BookingPaymentRepository {
  final BookingsService bookingsService;
  BookingPaymentRepositoryImplementation(this.bookingsService);

  @override
  Future<DataState<BookingStartedApiResponse>> bookingStarted(
      String? token,
      String? parkingspaceid,
      String? vehid,
      String? bookingdate,
      String? bookingtime,
      String duration,
      String amount) async {
    try {

      final httpResponse = await bookingsService.bookingStarted(
        token: token,parkingspaceid: parkingspaceid,vehid: vehid,bookingdate: bookingdate,bookingtime: bookingtime,duration: duration,amount: amount);

          if(httpResponse.response.statusCode == HttpStatus.ok){
            return DataSuccess(httpResponse.data);
          }else {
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
  Future<DataState<BookingCancelApiResponse>> bookingCancel(String? token, String? bookingid, String? paymentid, String? razorpayid) async {
    try {

      final httpResponse = await bookingsService.bookingCancel(
          token: token,bookingid: bookingid,paymentid: paymentid,razorpayid: razorpayid);

      if(httpResponse.response.statusCode == HttpStatus.ok){
        return DataSuccess(httpResponse.data);
      }else {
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
  Future<DataState<BookingConfirmApiResponse>> bookingConfirm(String? token, String? bookingid,String? paymentid,String? razorpayid,String amount) async {
    try {
      final httpResponse = await bookingsService.bookingConfirm(
          token: token,
          bookingid: bookingid,
          paymentid: paymentid,
          razorpayid: razorpayid,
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

}

