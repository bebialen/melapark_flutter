import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails/remote_savevehicledetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/usecases/getprofileDetails.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';

import '../../usecases/changevehicledetails.dart';

class RemoteChangeVehicleDetailsBloc
    extends Bloc<RemoteChangeVehicleDetailsEvent, RemoteChangeVehicleDetailsState> {
  final ChangeVehicleDetailsUsecase _changeVehicleDetailsUseCase;

  RemoteChangeVehicleDetailsBloc(this._changeVehicleDetailsUseCase)
      : super(const RemoteChangeVehicleDetailsLoading()) {
    on<changeVehicleDetails>(onChangeVehicleDetails);
  }

  void onChangeVehicleDetails(changeVehicleDetails event,
      Emitter<RemoteChangeVehicleDetailsState> emit) async {
    final dataState = await _changeVehicleDetailsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteChangeVehicleDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteChangeVehicleDetailsError(dataState.error!));
    }
  }
}
