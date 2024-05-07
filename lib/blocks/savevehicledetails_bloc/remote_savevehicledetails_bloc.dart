import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails/remote_savevehicledetails_state.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/usecases/getprofileDetails.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';

import '../../usecases/changevehicledetails.dart';
import '../../usecases/savevehicledetails.dart';

class RemoteSaveVehicleDetailsBloc
    extends Bloc<RemoteSaveVehicleDetailsEvent, RemoteSaveVehicleDetailsState> {
  final SaveVehicleDetailsUsecase _saveVehicleDetailsUseCase;

  RemoteSaveVehicleDetailsBloc(this._saveVehicleDetailsUseCase)
      : super(const RemoteSaveVehicleDetailsLoading()) {
    on<saveVehicleDetails>(onSaveVehicleDetails);
  }

  void onSaveVehicleDetails(saveVehicleDetails event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    final dataState = await _saveVehicleDetailsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteSaveVehicleDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveVehicleDetailsError(dataState.error!));
    }
  }
}
