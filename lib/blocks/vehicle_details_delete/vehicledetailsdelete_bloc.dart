import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:parkochi/blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import 'package:parkochi/blocks/vehicle_details_delete/vehicledetailsdelete_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import '../../usecases/deletevehicledetails.dart';
import '../../usecases/savevehicledetails.dart';

class RemoteDeleteVehicleDetailsBloc extends Bloc<
    RemoteDeleteVehicleDetailsEvent, RemoteDeleteVehicleDetailsState> {
  int? id;
  final DeleteVehicleDetailsUsecase _deleteVehicleDetailsUseCase;

  RemoteDeleteVehicleDetailsBloc(this._deleteVehicleDetailsUseCase)
      : super(const RemoteDeleteVehicleDetailsLoading()) {
    on<DeleteVehicleDetailsEvent>(onDeleteVehicleDetails);
    on<OnChangeId>(onChangeId);
  }

  void onChangeId(
      OnChangeId event, Emitter<RemoteDeleteVehicleDetailsState> emit) async {
    id = event.id;
  }


  void onDeleteVehicleDetails(DeleteVehicleDetailsEvent event,
      Emitter<RemoteDeleteVehicleDetailsState> emit) async {
    final dataState = await _deleteVehicleDetailsUseCase.deleteVehicleDetails(id);
    if (dataState is DataSuccess ) {
      emit(RemoteDeleteVehicleDetailsDone(dataState.data!));

      // print("+++++simple check hello vehicle details  is ${state.deleteVehicleDetails?.logCodes[0].logCode}");
      // if (state.deleteVehicleDetails?.logCodes[0].logCode == 4042){
      //
      //   emit(RemoteIsActiveBookingMessage('Active booking present for this vehicle'));
      // }else{
      //
      //   emit(RemoteDeletedVehicleMessage('Vehicle deleted sucessfully'));
      //
      // }
    }
    if (dataState is DataSuccess) {
      emit(RemoteDeleteVehicleDetailsLoading());
    }
    if (dataState is DataFailed) {
      emit(RemoteDeleteVehicleDetailsError(dataState.error!));
    }
  }
}
