import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/resources/data_state.dart';
import '../../usecases/get_bookingextenddetails_usecase.dart';
import 'booking_extend_details_event.dart';
import 'booking_extend_details_state.dart';


class ExtendbookDetailsBloc
    extends Bloc<ExtendbookDetailsEvent, ExtendBookDetailsState> {
  final GetExtendbookDetailsUseCase _getExtendbookDetailsUseCase;
  ExtendbookDetailsBloc(this._getExtendbookDetailsUseCase)
      : super(const ExtendBookDetailsLoading()) {
    on<GetExtendbookDetails>(onGetExtendbookDetails);
  }

  void onGetExtendbookDetails(
      GetExtendbookDetails event, Emitter<ExtendBookDetailsState> emit) async {
    final dataState = await _getExtendbookDetailsUseCase.extendBookings(event.bookingid);
    print('datastate in GetExtendbookDetails : ${dataState.data?.response.toString()}');
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(ExtendBookDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(ExtendBookDetailsError(dataState.error!));
    }
  }
}