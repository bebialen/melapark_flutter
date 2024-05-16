
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/payment/booking_cancel/payment_cancel_event.dart';
import 'package:winpark/blocks/payment/booking_cancel/payment_cancel_state.dart';

import '../../../core/resources/data_state.dart';
import '../../../usecases/bookingpayment_usecase.dart';

class BookingCancelBloc
    extends Bloc<BookingCancelEvent, BookingCancelState> {
  final BookingPaymentUseCase _getBookingPaymentUseCase;
  BookingCancelBloc(this._getBookingPaymentUseCase)
      : super(const BookingCancelLoading()) {
    on<PostBookingCancel>(onBookingCancel);
  }

  void onBookingCancel(
      PostBookingCancel event, Emitter<BookingCancelState> emit) async {
    final dataState = await _getBookingPaymentUseCase.bookingCancel(event.bookingid,event.paymentid,event.razorpayid);
    if (dataState is DataSuccess && dataState.data!.status) {
      print( dataState.data?.response.toString());
      emit(BookingCancelDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(BookingCancelError(dataState.error!));
    }
  }
}