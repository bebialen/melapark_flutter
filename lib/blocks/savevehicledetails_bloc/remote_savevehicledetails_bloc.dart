import 'package:flutter_bloc/flutter_bloc.dart';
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
    on<SaveVehicleDetailsEvent>(onSaveVehicleDetails);
}

  void onSaveVehicleDetails(SaveVehicleDetailsEvent event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
    final dataState = await _saveVehicleDetailsUseCase.saveVehicleDetails(event.token, event.vehtype, event.vehmake, event.vehmodel, event.isprimary, event.isowner,event.segment );
    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsDone(dataState.data!));
      print(dataState);
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveVehicleDetailsError(dataState.error!));
      print(dataState);
    }
  }
}
