import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/payment/extend_confirm/paymentextend_confirm_event.dart';
import 'package:parkochi/blocks/payment/extend_confirm/paymentextend_confirm_state.dart';

import '../../../core/resources/data_state.dart';
import '../../../usecases/bookingpayment_extend_usecase.dart';

class BookingExtendConfirmBloc
    extends Bloc<BookingExtendConfirmEvent, BookingExtendConfirmState> {
  final BookingPaymentExtendUseCase _getBookingPaymentExtendUseCase;
  BookingExtendConfirmBloc(this._getBookingPaymentExtendUseCase)
      : super(const BookingExtendConfirmLoading()) {
    on<PostBookingExtendConfirm>(onBookingExtendConfirm);
  }

  void onBookingExtendConfirm(
      PostBookingExtendConfirm event, Emitter<BookingExtendConfirmState> emit) async {
    final dataState = await _getBookingPaymentExtendUseCase.bookingExtendConfirm(
        event.bookingid,
        event.razorpayid,
        event.paymentid,
        event.duration,
        event.paytype);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(BookingExtendConfirmDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(BookingExtendConfirmError(dataState.error!));
    }
  }
}