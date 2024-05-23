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
// <<<<<<< HEAD
//   int? isprimary;
//   int? isowner;
  int? isedit;
  // int? isId;
// =======
  int? isprimary = 0;
  int? isowner = 0;
  // int? edit = 0;
  int? id = 0;
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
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
// <<<<<<< HEAD
    on<OnChangeisEdit>(onChangeIsEdit);
//     on<OnChangeisId>(onChangeIsId);
// =======
    on<OnChangeSaveId>(onChangeId);
  }

  void onChangeId(
      OnChangeSaveId event, Emitter<RemoteSaveVehicleDetailsState> emit) async {
    id = event.id;
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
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
      emit(SaveVehicleDetailsNullError(
          'Vehno is null or empty')); // Emit error state if validation fails
      return;
    }
    print(event.vehno);
    vehno = event.vehno;
    // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
  }

// <<<<<<< HEAD
//     void onChangeVehNo(
//        OnChangeVehNo event,
//        Emitter<RemoteSaveVehicleDetailsState> emit,
//        ) async {
//
//      print(event.vehno);
//      vehno = event.vehno;
//      // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
//    }
//
//    void onChangeVehNo2(
//        OnChangeVehNo2 event,
//        Emitter<RemoteSaveVehicleDetailsState> emit,
//        ) async {
//
//      print(event.vehno2);
//      vehno2 = event.vehno2;
//      // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
//    }
//
//    void onChangeVehNo3(
//        OnChangeVehNo3 event,
//        Emitter<RemoteSaveVehicleDetailsState> emit,
//        ) async {
//
//      print(event.vehno3);
//      vehno3 = event.vehno3;
//      // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
//    }
//
// =======
  void onChangeVehNo2(
      OnChangeVehNo2 event,
      Emitter<RemoteSaveVehicleDetailsState> emit,
      ) async {
    if (!event.isValid()) {
      emit(SaveVehicleDetailsNullError(
          'Vehno2 is null or empty')); // Emit error state if validation fails
      return;
    }
    print(event.vehno2);
    vehno2 = event.vehno2;
    // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
  }
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558

  void onChangeVehNo3(
      OnChangeVehNo3 event,
      Emitter<RemoteSaveVehicleDetailsState> emit,
      ) async {
    if (!event.isValid()) {
      emit(SaveVehicleDetailsNullError(
          'Vehno3 is null or empty')); // Emit error state if validation fails
      return;
    }
    print(event.vehno3);
    vehno3 = event.vehno3;
    // emit(RemoteSaveVehicleDetailsLoading()); // Example emit
  }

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
  // void onChangeIsId(OnChangeisId event,
  //     Emitter<RemoteSaveVehicleDetailsState> emit) async {
  //   isId = event.id;
  // }


  void onSaveVehicleDetails(SaveVehicleDetailsEvent event,
      Emitter<RemoteSaveVehicleDetailsState> emit) async {
    final dataState = await _saveVehicleDetailsUseCase.saveVehicleDetails(
// <<<<<<< HEAD
//         vehtype, segment, '${vehno}${vehno2}${vehno3}', isprimary, isowner,isedit,isId);
// =======
        vehtype,
        segment,
        '${vehno}${vehno2}${vehno3}',
        isprimary,
        isowner,
        id == 0 ? 0 : 1,
        id);
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsDone(dataState.data!));
      if (state.saveVehicleDetails?.logCodes[0].logCode == 1064) {
        emit(SaveVehicleDetailsValidation(
            state.saveVehicleDetails!.logCodes[0].logMsg.toString()));
      } else {
        emit(RemoteSaveVehicleDetailsDone(dataState.data!));
        emit(SaveVehicleDetailsValidation('Vehicle Saved Sucessfully'));

        print('--data state done');
      }

      print(dataState);
    }
    // if (dataState.data==null||dataState.data==''){
    //   emit(SaveVehicleDetailsNullError('The Fields are empty'));
    //   print('--data state null');
    //   print(dataState);
    // }
    if (dataState is DataSuccess) {
      emit(RemoteSaveVehicleDetailsLoading());
      print('--data state loading');
      print(dataState);
    }
    if (dataState is DataFailed) {
      print('--data state error');
      emit(RemoteSaveVehicleDetailsError(dataState.error!));
    }
  }
}
