import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/pastbooking/remote_pastbookings_bloc.dart';
import 'package:parkochi/blocks/pastbooking/remote_pastbookings_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/usecases/get_bookings.dart';
import 'package:parkochi/blocks/bookings/remote_bookings_bloc.dart';
import 'package:parkochi/blocks/bookings/remote_bookings_state.dart';

import '../../usecases/get_pastbookings.dart';

class RemotePastBookingsBloc
    extends Bloc<RemotePastBookingsEvent, RemotePastBookingsState> {
  final GetPastBookingsUseCase _getPastBookingsUseCase;
  RemotePastBookingsBloc(this._getPastBookingsUseCase)
      : super(const RemotePastBookingsLoading()) {
    on<GetPastBookings>(onGetPastBookings);
  }

  void onGetPastBookings(
      GetPastBookings event, Emitter<RemotePastBookingsState> emit) async {
    final dataState = await _getPastBookingsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemotePastBookingsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemotePastBookingsError(dataState.error!));
    }
  }
}
