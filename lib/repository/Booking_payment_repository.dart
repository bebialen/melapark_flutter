import 'package:winpark/models/post/BookingCancelModel.dart';
import 'package:winpark/models/post/BookingConfirmModel.dart';

import '../core/resources/data_state.dart';
import '../models/post/BookingStartedModel.dart';

abstract class BookingPaymentRepository{
  Future<DataState<BookingStartedApiResponse>> bookingStarted(String? token, String? parkingid,String? vehid,String? bookingdate,String? bookingtime,String duration,String amount );
  Future<DataState<BookingConfirmApiResponse>> bookingConfirm(String? token, String? bookingid,String? paymentid,String? razorpayid,String amount );
  Future<DataState<BookingCancelApiResponse>> bookingCancel(String? token, String? bookingid,String? paymentid,String? razorpayid );
}