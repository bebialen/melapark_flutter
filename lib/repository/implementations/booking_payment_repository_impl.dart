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
