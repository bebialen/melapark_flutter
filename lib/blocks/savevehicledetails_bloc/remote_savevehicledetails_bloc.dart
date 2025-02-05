import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import '../../usecases/savevehicledetails.dart';

class RemoteSaveVehicleDetailsBloc
    extends Bloc<RemoteSaveVehicleDetailsEvent, RemoteSaveVehicleDetailsState> {
  String? vehtype;
  String? segment;
  String? vehno;
  String? vehno2;
  String? vehno3;
  int? isedit;
  int? isprimary = 0;
  int? isowner = 0;
  int? id = 0;
  final SaveVehicleDetailsUsecase _saveVehicleDetailsUseCase;

  RemoteSaveVehicleDetailsBloc(this._saveVehicleDetailsUseCase)
      : super(const RemoteSaveVehicleDetailsLoading()) {
    on<SaveVehicleDetailsEvent>(onSaveVehicleDetails);
    on<OnChangeVehType>(onChangeVehType);
    on<OnChangeSegment>(onChangeSegment);
    on<OnChangeVehNo>(onChangeVehNo);
    // on<OnChangeVehNo2>(onChangeVehNo2);
    // on<OnChangeVehNo3>(onChangeVehNo3);
    on<OnChangeIsPrimary>(onChangeisPrimary);
    on<OnChangeisOwner>(onChangeIsOwner);
    on<OnChangeisEdit>(onChangeIsEdit);

    on<OnChangeSaveId>(onChangeId);
  }

  void onChangeId(
      OnChangeSaveId event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
    id = event.id;
  }

  void onChangeVehType(OnChangeVehType event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    vehtype = event.vehtype;
  }

  void onChangeSegment(OnChangeSegment event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    segment = event.segment;
  }

  void onChangeVehNo(
      OnChangeVehNo event,
      Emitter<RemoteSaveVehicleDetailsState> emit,
      ) async {
    if (!event.isValid()) {
      emit(SaveVehicleDetailsNullError('Vehno is null or empty')); // Emit error state if validation fails
      return;
    }
    vehno = event.vehno;
    // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
  }
  // void onChangeVehNo2(
  //     OnChangeVehNo2 event,
  //     Emitter<RemoteSaveVehicleDetailsState> emit,
  //     ) async {
  //   if (!event.isValid()) {
  //     emit(SaveVehicleDetailsNullError(
  //         'Vehno2 is null or empty')); // Emit error state if validation fails
  //     return;
  //   }
  //   vehno2 = event.vehno2;
  //   // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
  // }
  //
  // void onChangeVehNo3(
  //     OnChangeVehNo3 event,
  //     Emitter<RemoteSaveVehicleDetailsState> emit,
  //     ) async {
  //   if (!event.isValid()) {
  //     emit(SaveVehicleDetailsNullError(
  //         'Vehno3 is null or empty')); // Emit error state if validation fails
  //     return;
  //   }
  //   vehno3 = event.vehno3;
  // }

  void onChangeisPrimary(OnChangeIsPrimary event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    isprimary = event.isPrimary;
  }

  void onChangeIsOwner(OnChangeisOwner event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    isowner = event.isOwner;
  }
  void onChangeIsEdit(OnChangeisEdit event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    isedit = event.isEdit;
  }



  void onSaveVehicleDetails(SaveVehicleDetailsEvent event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    final dataState = await _saveVehicleDetailsUseCase.saveVehicleDetails(

        vehtype,
        segment,
        '${vehno}',
        isprimary,
        isowner,
        id == 0 ? 0 : 1,
        id);
    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsDone(dataState.data!));
      if (state.saveVehicleDetails?.logCodes[0].logCode == 1064) {
        emit(SaveVehicleDetailsValidation(
            state.saveVehicleDetails!.logCodes[0].logMsg.toString()));
      }
      if (state.saveVehicleDetails?.logCodes[0].logCode == 1063) { //
        emit(SaveVehicleDetailsValidation(
            state.saveVehicleDetails!.logCodes[0].logMsg.toString()));
      }

      else {
        emit(RemoteSaveVehicleDetailsDone(dataState.data!));
        emit(SaveVehicleDetailsValidation('Vehicle Save Sucessfully'));

      }

    }

    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsLoading());
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveVehicleDetailsError(dataState.error!));
    }
  }
}
