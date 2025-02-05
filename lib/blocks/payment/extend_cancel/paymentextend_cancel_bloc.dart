import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/payment/extend_cancel/paymentextend_cancel_event.dart';
import 'package:parkochi/blocks/payment/extend_cancel/paymentextend_cancel_state.dart';

import '../../../core/resources/data_state.dart';
import '../../../usecases/bookingpayment_extend_usecase.dart';

class BookingExtendCancelBloc extends Bloc<BookingExtendCancelEvent, BookingExtendCancelState> {
  final BookingPaymentExtendUseCase _getBookingPaymentExtendUseCase;
  BookingExtendCancelBloc(this._getBookingPaymentExtendUseCase)
      : super(const BookingExtendCancelLoading()) {
    on<PostBookingExtendCancel>(onBookingExtendCancel);
  }

  void onBookingExtendCancel(
      PostBookingExtendCancel event, Emitter<BookingExtendCancelState> emit) async {
    final dataState = await _getBookingPaymentExtendUseCase.bookingExtendCancel(
        event.bookingid, event.paymentid, event.duration);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(BookingExtendCancelDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(BookingExtendCancelError(dataState.error!));
    }
  }
}