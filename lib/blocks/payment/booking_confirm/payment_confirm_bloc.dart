import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_event.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_state.dart';

import '../../../core/resources/data_state.dart';
import '../../../usecases/bookingpayment_usecase.dart';

class BookingConfirmBloc
    extends Bloc<BookingConfirmEvent, BookingConfirmState> {
  final BookingPaymentUseCase _getBookingPaymentUseCase;
  BookingConfirmBloc(this._getBookingPaymentUseCase)
      : super(const BookingConfirmLoading()) {
    on<PostBookingConfirm>(onBookingConfirm);
  }

  void onBookingConfirm(
      PostBookingConfirm event, Emitter<BookingConfirmState> emit) async {
    final dataState = await _getBookingPaymentUseCase.bookingConfirm(
        event.bookingid,
        event.paymentid,
        event.razorpayid,
        event.amount,
        event.paymentType);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(BookingConfirmDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(BookingConfirmError(dataState.error!));
    }
  }
}
