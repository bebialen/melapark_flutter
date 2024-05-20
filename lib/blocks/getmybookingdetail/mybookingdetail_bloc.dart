import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/resources/data_state.dart';
import '../../usecases/get_mybookingdetail.dart';
import 'mybookingdetail_event.dart';
import 'mybookingdetail_event.dart';
import 'mybookingdetail_state.dart';

class MyBookingDetailBloc
    extends Bloc<MyBookingDetailEvent, MyBookingDetailState> {
  final GetMyBookingDetailUseCase _getMyBookingDetailUseCase;

  MyBookingDetailBloc(this._getMyBookingDetailUseCase)
      : super(const MyBookingDetailLoading()) {
    on<GetMyBookingDetail>(onGetMyBookingDetail);
  }

  void onGetMyBookingDetail(
      GetMyBookingDetail event, Emitter<MyBookingDetailState> emit) async {
    final dataState = await _getMyBookingDetailUseCase.call(
        params: MyBookingDetailParams(bookingId: event.bookingId));
    print('datastate in getmybookingdetail : ${dataState.data?.response.toString()}');
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(MyBookingDetailDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(MyBookingDetailError(dataState.error!));
    }
  }
}
