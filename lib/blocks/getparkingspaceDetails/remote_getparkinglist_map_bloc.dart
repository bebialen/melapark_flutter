import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkingslist_map_event.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkingslist_map_state.dart';
import 'package:parkochi/core/resources/data_state.dart';

import '../../usecases/getParkingsList.dart';

class RemoteGetParkingsListMapBloc
    extends Bloc<RemoteGetParkingsListMapEvent, RemoteGetParkingsListMapState> {
  final GetParkingsListUseCase _GetParkingsListUseCase;
  RemoteGetParkingsListMapBloc(this._GetParkingsListUseCase)
      : super(const RemoteGetParkingsListMapLoading()) {
    on<GetParkingsListMap>(onGetParkingsList);
  }

  void onGetParkingsList(GetParkingsListMap event,
      Emitter<RemoteGetParkingsListMapState> emit) async {
    final dataState = await _GetParkingsListUseCase.getParkingsList(
        event.lat, event.lng, event.orgId);
    // final dataState = await _GetParkingsListUseCase.getParkingsList(
    //     "8.5241", "76.9366", event.orgId);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetParkingsListMapDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetParkingsListMapError(dataState.error!));
    }
  }
}
