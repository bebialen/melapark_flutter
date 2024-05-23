import '../core/resources/data_state.dart';
import '../models/post/BookingExtendCancel.dart';
import '../models/post/BookingExtendConfirm.dart';
import '../models/post/BookingExtendStarted.dart';
import '../repository/booking_payment_extend_repository.dart';

class BookingPaymentExtendUseCase {
  final BookingPaymentExtendRepository _BookingPaymentExtendRepository;

  BookingPaymentExtendUseCase(this._BookingPaymentExtendRepository);

  Future<DataState<BookingExtendStartedApiResponse>> bookingExtendStarted(
      String? bookingid,
      String? duration,
      String? amount) {
    return _BookingPaymentExtendRepository.bookingExtendStarted(
       bookingid, duration, amount);
  }

  Future<DataState<BookingExtendConfirmApiResponse>> bookingExtendConfirm(
      String? bookingid,
      String? razorpayid,
      int? paymentid,
      String? duration,
      String? paytype) {
    return _BookingPaymentExtendRepository.bookingExtendConfirm(
        bookingid, razorpayid, paymentid, duration,paytype);
  }

  Future<DataState<BookingExtendCancelApiResponse>> bookingExtendCancel(
      String? bookingid, String? paymentid, String? duration) {
    return _BookingPaymentExtendRepository.bookingExtendCancel(
        bookingid, paymentid, duration);
  }
}