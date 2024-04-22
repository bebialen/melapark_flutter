import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/bookings/remote_bookings_bloc.dart';
import 'package:winpark/blocks/bookings/remote_bookings_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/usecases/get_bookings.dart';

class RemoteBookingsBloc
    extends Bloc<RemoteBookingsEvent, RemoteBookingsState> {
  final GetBookingsUseCase _getBookingsUseCase;
  RemoteBookingsBloc(this._getBookingsUseCase)
      : super(const RemoteBookingsLoading()) {
    on<GetBookings>(onGetBookings);
  }

  void onGetBookings(
      GetBookings event, Emitter<RemoteBookingsState> emit) async {
    final dataState = await _getBookingsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.isnotEmpty) {
      emit(RemoteBookingsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteBookingsError(dataState.error!));
    }
  }
}
