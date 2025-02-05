import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/prebook_detials/prebook_details_event.dart';
import 'package:parkochi/blocks/prebook_detials/prebook_details_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/usecases/gte_prebook_details.dart';

class PrebookDetailsBloc
    extends Bloc<PrebookDetailsEvent, PrebookDetailsState> {
  final GetPrebookDetailsUseCase getPrebookDetails;
  PrebookDetailsBloc(this.getPrebookDetails)
      : super(const PrebookDetailsLoading()) {
    on<GetPrebookDetails>(onGetPrebookDetails);
  }

  void onGetPrebookDetails(
      GetPrebookDetails event, Emitter<PrebookDetailsState> emit) async {
    final dataState =
        await getPrebookDetails.call(params: event.parkingSpaceId);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(PrebookDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(PrebookDetailsError(dataState.error!));
    }
  }
}
