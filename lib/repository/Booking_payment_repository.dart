import 'package:parkochi/models/post/BookingCancelModel.dart';
import 'package:parkochi/models/post/BookingConfirmModel.dart';

import '../core/resources/data_state.dart';
import '../models/post/BookingStartedModel.dart';

abstract class BookingPaymentRepository {
  Future<DataState<BookingStartedApiResponse>> bookingStarted(
      String? parkingid,
      String? vehid,
      String? bookingdate,
      String? bookingtime,
      String duration,
      String amount);
  Future<DataState<BookingConfirmApiResponse>> bookingConfirm(String? bookingid,
      int? paymentid, String? razorpayid, double amount, String payType);

  Future<DataState<BookingCancelApiResponse>> bookingCancel(
      String? bookingid, String? paymentid, String? razorpayid, );
}
