import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/savevehicledetails.dart';

class RemoteSaveVehicleDetailsBloc
    extends Bloc<RemoteSaveVehicleDetailsEvent, RemoteSaveVehicleDetailsState> {
   String? vehtype;
   String? segment;
   String? vehno;
   String? vehno2;
   String? vehno3;
   int? isprimary;
   int? isowner;
  final SaveVehicleDetailsUsecase _saveVehicleDetailsUseCase;

  RemoteSaveVehicleDetailsBloc(this._saveVehicleDetailsUseCase)
      : super(const RemoteSaveVehicleDetailsLoading()) {
    on<SaveVehicleDetailsEvent>(onSaveVehicleDetails);
    on<OnChangeVehType>(onChangeVehType);
    on<OnChangeSegment>(onChangeSegment);
    on<OnChangeVehNo>(onChangeVehNo);
    on<OnChangeVehNo2>(onChangeVehNo2);
    on<OnChangeVehNo3>(onChangeVehNo3);
    on<OnChangeIsPrimary>(onChangeisPrimary);
    on<OnChangeisOwner>(onChangeIsOwner);
  }

  void onChangeVehType(OnChangeVehType event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.vehtype);
    vehtype = event.vehtype;
  }

  void onChangeSegment(OnChangeSegment event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.segment);
    segment = event.segment;
  }

  void onChangeVehNo(
      OnChangeVehNo event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.vehno);
    vehno = event.vehno;
  }

  void onChangeVehNo2(
      OnChangeVehNo2 event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.vehno2);
    vehno2 = event.vehno2;
  }

  void onChangeVehNo3(
      OnChangeVehNo3 event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.vehno3);
    vehno3 = event.vehno3;
  }

  void onChangeisPrimary(OnChangeIsPrimary event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.isPrimary);
    isprimary = event.isPrimary;
  }

  void onChangeIsOwner(OnChangeisOwner event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    print(event.isOwner);
    isowner = event.isOwner;
  }

  void onSaveVehicleDetails(SaveVehicleDetailsEvent event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    final dataState = await _saveVehicleDetailsUseCase.saveVehicleDetails(
        vehtype, segment, '${vehno}${vehno2}${vehno3}', isprimary, isowner);
    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsDone(dataState.data!));
      print(dataState);
    }
    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsLoading());
      print(dataState);
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveVehicleDetailsError(dataState.error!));
      print(dataState);
    }
  }
}
