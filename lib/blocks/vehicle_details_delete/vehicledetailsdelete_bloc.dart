import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/deletevehicledetails.dart';
import '../../usecases/savevehicledetails.dart';

class RemoteDeleteVehicleDetailsBloc
    extends Bloc<RemoteDeleteVehicleDetailsEvent, RemoteDeleteVehicleDetailsState> {

  int? id;
  final DeleteVehicleDetailsUsecase _deleteVehicleDetailsUseCase;

  RemoteDeleteVehicleDetailsBloc(this._deleteVehicleDetailsUseCase)
      : super(const RemoteDeleteVehicleDetailsLoading()) {
    on<DeleteVehicleDetailsEvent>(onDeleteVehicleDetails);
    // on<OnChangeVehType>(onChangeVehType);
    // on<OnChangeSegment>(onChangeSegment);
    // on<OnChangeVehNo>(onChangeVehNo);
    // on<OnChangeVehNo2>(onChangeVehNo2);
    // on<OnChangeVehNo3>(onChangeVehNo3);
    // on<OnChangeIsPrimary>(onChangeisPrimary);
    // on<OnChangeisOwner>(onChangeIsOwner);
  }

  // void onDeleteVehicleDetails(OnDeleteVehicleDetails event,
  //     Emitter<RemoteDeleteVehicleDetailsState> emit) async {
  //   print(event.id);
  //
  // }
  //
  // void onChangeSegment(OnChangeSegment event,
  //     Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   print(event.segment);
  //   segment = event.segment;
  // }
  //
  // void onChangeVehNo(
  //     OnChangeVehNo event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   print(event.vehno);
  //   vehno = event.vehno;
  // }
  //
  // void onChangeVehNo2(
  //     OnChangeVehNo2 event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   print(event.vehno2);
  //   vehno2 = event.vehno2;
  // }
  //
  // void onChangeVehNo3(
  //     OnChangeVehNo3 event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   print(event.vehno3);
  //   vehno3 = event.vehno3;
  // }
  //
  // void onChangeisPrimary(OnChangeIsPrimary event,
  //     Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   print(event.isPrimary);
  //   isprimary = event.isPrimary;
  // }
  //
  // void onChangeIsOwner(OnChangeisOwner event,
  //     Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   print(event.isOwner);
  //   isowner = event.isOwner;


  void onDeleteVehicleDetails(DeleteVehicleDetailsEvent event,
      Emitter<RemoteDeleteVehicleDetailsState> emit) async {
    final dataState = await _deleteVehicleDetailsUseCase.deleteVehicleDetails(
        id);
    if (dataState is DataSuccess) {
      emit(RemoteDeleteVehicleDetailsDone(dataState.data!));
      print(dataState);
    }
    if (dataState is DataSuccess) {
      emit(RemoteDeleteVehicleDetailsLoading());
      print(dataState);
    }
    if (dataState is DataFailed) {
      emit(RemoteDeleteVehicleDetailsError(dataState.error!));
      print(dataState);
    }
  }
}
