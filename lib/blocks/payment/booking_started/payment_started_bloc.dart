import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_event.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_state.dart';

import '../../../core/resources/data_state.dart';
import '../../../usecases/bookingpayment_usecase.dart';

class BookingStartedBloc
    extends Bloc<BookingStartedEvent, BookingStartedState> {
  final BookingPaymentUseCase _getBookingPaymentUseCase;
  BookingStartedBloc(this._getBookingPaymentUseCase)
      : super(const BookingStartedLoading()) {
    on<PostBookingStarted>(onBookingStarted);
  }

  void onBookingStarted(
      PostBookingStarted event, Emitter<BookingStartedState> emit) async {
    emit(BookingStartedLoading());
    final dataState = await _getBookingPaymentUseCase.bookingStarted(
        event.parkingspaceid,
        event.vehid,
        event.bookingdate,
        event.bookingtime,
        event.duration,
        event.amount);
    print(dataState);
    if (dataState is DataSuccess && dataState.data!.status) {
      print('emitting booking started done');
      emit(BookingStartedDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(BookingStartedError(dataState.error!));
    }
  }
}
