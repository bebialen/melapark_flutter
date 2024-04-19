import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/booking/domain/usecases/get_bookings.dart';
import 'package:winpark/features/booking/presentation/bloc/bookings/remote/remote_bookings_bloc.dart';
import 'package:winpark/features/booking/presentation/bloc/bookings/remote/remote_bookings_state.dart';



class RemoteBookingsBloc extends Bloc<RemoteBookingsEvent, RemoteBookingsState> {
  final GetBookingsUseCase _getBookingsUseCase;
  RemoteBookingsBloc(this._getBookingsUseCase) : super(const RemoteBookingsLoading()) {
    on<GetBookings>(onGetBookings);
  }

  void onGetBookings(
      GetBookings event, Emitter<RemoteBookingsState> emit) async {
    final dataState = await _getBookingsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.isNotEmpty) {
      emit(RemoteBookingsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteBookingsError(dataState.error!));
    }
  }
}
