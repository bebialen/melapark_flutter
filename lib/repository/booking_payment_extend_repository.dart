import '../core/resources/data_state.dart';
import '../models/post/BookingExtendCancel.dart';
import '../models/post/BookingExtendConfirm.dart';
import '../models/post/BookingExtendStarted.dart';

abstract class BookingPaymentExtendRepository {
  Future<DataState<BookingExtendStartedApiResponse>> bookingExtendStarted(
      String? bookingid,
      String? duration,
      String? amount);
  Future<DataState<BookingExtendConfirmApiResponse>> bookingExtendConfirm(String? bookingid,
      String? razorpayid,int? paymentid,  String? duration, String? paytype);

  Future<DataState<BookingExtendCancelApiResponse>> bookingExtendCancel(
      String? bookingid, String? paymentid,String? duration );
}
