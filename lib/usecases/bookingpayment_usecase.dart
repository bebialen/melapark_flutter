import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/post/BookingCancelModel.dart';
import 'package:winpark/models/post/BookingConfirmModel.dart';
import 'package:winpark/models/post/BookingStartedModel.dart';

import '../core/resources/data_state.dart';
import '../repository/Booking_payment_repository.dart';

class BookingPaymentUseCase {
  final BookingPaymentRepository _BookingPaymentRepository;

  BookingPaymentUseCase(this._BookingPaymentRepository);

  Future<DataState<BookingStartedApiResponse>> bookingStarted(String? token, String? parkingspaceid, String? vehid,String? bookingdate,String? bookingtime,String duration,String amount ) {
    return _BookingPaymentRepository.bookingStarted(token,parkingspaceid,vehid,bookingdate,bookingtime,duration,amount);
  }
  Future<DataState<BookingConfirmApiResponse>> bookingConfirm(String? token,String? bookingid,String? paymentid,String? razorpayid,String amount){
    return _BookingPaymentRepository.bookingConfirm(token, bookingid, paymentid, razorpayid, amount);
  }

  Future<DataState<BookingCancelApiResponse>> bookingCancel(String? token,String? bookingid,String? paymentid,String? razorpayid){
    return _BookingPaymentRepository.bookingCancel(token, bookingid, paymentid, razorpayid);
  }



}