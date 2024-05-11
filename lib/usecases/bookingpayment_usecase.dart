import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/post/BookingCancelModel.dart';
import 'package:winpark/models/post/BookingConfirmModel.dart';
import 'package:winpark/models/post/BookingStartedModel.dart';

import '../core/resources/data_state.dart';
import '../repository/Booking_payment_repository.dart';

class BookingPaymentUseCase {
  final BookingPaymentRepository _BookingPaymentRepository;

  BookingPaymentUseCase(this._BookingPaymentRepository);

  Future<DataState<BookingStartedApiResponse>> bookingStarted(
      String? parkingspaceid,
      String? vehid,
      String? bookingdate,
      String? bookingtime,
      String duration,
      String amount) {
    return _BookingPaymentRepository.bookingStarted(
        parkingspaceid, vehid, bookingdate, bookingtime, duration, amount);
  }

  Future<DataState<BookingConfirmApiResponse>> bookingConfirm(String? bookingid,
      int? paymentid, String? razorpayid, double amount, String payType) {
    return _BookingPaymentRepository.bookingConfirm(
        bookingid, paymentid, razorpayid, amount, payType);
  }

  Future<DataState<BookingCancelApiResponse>> bookingCancel(
      String? bookingid, String? paymentid, String? razorpayid, String razorpayid) {
    return _BookingPaymentRepository.bookingCancel(
        bookingid, paymentid, razorpayid);
  }
}
