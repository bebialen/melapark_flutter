import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getparkingspace/remote_getparkingspace_bloc.dart';
import 'package:winpark/blocks/getparkingspace/remote_getparkingspace_event.dart';
import 'package:winpark/blocks/getparkingspace/remote_getparkingspace_state.dart';
import 'package:winpark/core/resources/data_state.dart';


import '../../usecases/get_parkingspace.dart';

class RemoteGetParkingSpacesBloc
    extends Bloc<RemoteGetParkingSpacesEvent, RemoteGetParkingSpacesState> {
  final GetParkingSpacesUseCase _getParkingSpacesUseCase;
  RemoteGetParkingSpacesBloc(this._getParkingSpacesUseCase)
      : super(const RemoteGetParkingSpacesLoading()) {
    on<GetParkingSpaces>(onGetParkingSpaces);
  }

  void onGetParkingSpaces(
      GetParkingSpaces event, Emitter<RemoteGetParkingSpacesState> emit) async {
    final dataState = await _getParkingSpacesUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetParkingSpacesDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetParkingSpacesError(dataState.error!));
    }
  }
}




