import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/refundRequested/refundRequested_event.dart';
import 'package:parkochi/blocks/refundRequested/refundRequested_state.dart';

import '../../core/resources/data_state.dart';
import '../../usecases/refundRequested_usecase.dart';

class RefundRequestedBloc extends Bloc<RefundRequestedEvent, RefundRequestedState> {
  final RefundRequestedUseCase _getRefundRequestedUseCase;
  RefundRequestedBloc(this._getRefundRequestedUseCase)
      : super(const RefundRequestedLoading()) {
    on<PostRefundRequested>(onPostRefundRequested);
  }

  void onPostRefundRequested(
      PostRefundRequested event, Emitter<RefundRequestedState> emit) async {
    final dataState = await _getRefundRequestedUseCase.refundRequested(event.bookingid, event.payid, event.amount, event.charges, event.canceltime);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RefundRequestedDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RefundRequestedError(dataState.error!));
    }
  }
}