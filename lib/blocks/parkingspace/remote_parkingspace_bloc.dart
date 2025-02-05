import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:parkochi/blocks/parkingspace/remote_parkingspace_state.dart';

import '../../usecases/get_parkingspace.dart';

class RemoteParkingspacesBloc
    extends Bloc<RemoteParkingspacesEvent, RemoteParkingspaceState> {
  final GetParkingspaceUseCase _getParkingspaceUseCase;
  RemoteParkingspacesBloc(this._getParkingspaceUseCase)
      : super(const RemoteParkingspaceLoading()) {
    on<GetParkingspaces>(onGetParkingspaces);
  }

  void onGetParkingspaces(
      GetParkingspaces event, Emitter<RemoteParkingspaceState> emit) async {
    final dataState = await _getParkingspaceUseCase.getParkingspace(event.lat,event.lng);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteParkingspaceDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteParkingspaceError(dataState.error!));
    }
  }
}
