import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/getVehicleDetails/remote_getprofiledetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/usecases/getprofileDetails.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';

import '../../usecases/get_vehicledetails.dart';

class RemoteGetVehicleDetailsBloc
    extends Bloc<RemoteGetVehicleDetailsEvent, RemoteGetVehicleDetailsState> {
  final GetVehicleDetailsUsecase _getVehicleDetailsUseCase;

  RemoteGetVehicleDetailsBloc(this._getVehicleDetailsUseCase)
      : super(const RemoteGetVehicleDetailsLoading()) {
    on<getVehicleDetails>(onGetVehicleDetails);
  }

  void onGetVehicleDetails(getVehicleDetails event,
      Emitter<RemoteGetVehicleDetailsState> emit) async {
    final dataState = await _getVehicleDetailsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetVehicleDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetVehicleDetailsError(dataState.error!));
    }
  }
}
