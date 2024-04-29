import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/prebook_timing/prebook_timing_event.dart';
import 'package:winpark/blocks/prebook_timing/prebook_timing_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/usecases/get_prebook_timing.dart';

class PrebookTimingBloc extends Bloc<PrebookTimingEvent, PrebookTimingState> {
  final GetPrebookTimingUseCase getPrebookTimingUseCase;
  PrebookTimingBloc(this.getPrebookTimingUseCase)
      : super(const PrebookTimingLoading()) {
    on<GetPrebookTiming>(onGetPrebookTiming);
  }

  void onGetPrebookTiming(
      GetPrebookTiming event, Emitter<PrebookTimingState> emit) async {
    final dataState = await getPrebookTimingUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(PrebookTimingDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(PrebookTimingError(dataState.error!));
    }
  }
}
