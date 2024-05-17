import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/payment/extend_started/paymentextend_started_event.dart';
import 'package:winpark/blocks/payment/extend_started/paymentextend_started_state.dart';

import '../../../core/resources/data_state.dart';
import '../../../usecases/bookingpayment_extend_usecase.dart';

class BookingExtendStartedBloc
    extends Bloc<BookingExtendStartedEvent, BookingExtendStartedState> {
  final BookingPaymentExtendUseCase _getBookingPaymentExtendUseCase;
  BookingExtendStartedBloc(this._getBookingPaymentExtendUseCase)
      : super(const BookingExtendStartedLoading()) {
    on<PostBookingExtendStarted>(onBookingExtendStarted);
  }

  void onBookingExtendStarted(
      PostBookingExtendStarted event, Emitter<BookingExtendStartedState> emit) async {
    emit(BookingExtendStartedLoading());
    final dataState = await _getBookingPaymentExtendUseCase.bookingExtendStarted(
        event.bookingid,
        event.duration,
        event.amount);
    print(dataState);
    if (dataState is DataSuccess && dataState.data!.status) {
      print('emitting booking started done');
      emit(BookingExtendStartedDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(BookingExtendStartedError(dataState.error!));
    }
  }
}