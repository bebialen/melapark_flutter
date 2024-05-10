import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_event.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import 'package:winpark/core/resources/data_state.dart';


import '../../usecases/getParkingsList.dart';

class RemoteGetParkingsListBloc
    extends Bloc<RemoteGetParkingsListEvent, RemoteGetParkingsListState> {
  final GetParkingsListUseCase _GetParkingsListUseCase;
  RemoteGetParkingsListBloc(this._GetParkingsListUseCase)
      : super(const RemoteGetParkingsListLoading()) {
    on<GetParkingsList>(onGetParkingsList);
  }

  void onGetParkingsList(
      GetParkingsList event, Emitter<RemoteGetParkingsListState> emit) async {
    final dataState = await _GetParkingsListUseCase.getParkingsList(event.token, event.lat, event.lng, event.orgId);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetParkingsListDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetParkingsListError(dataState.error!));
    }
  }
}




