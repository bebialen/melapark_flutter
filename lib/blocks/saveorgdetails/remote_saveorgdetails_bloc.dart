import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_event.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/saveorgdetails.dart';

class RemoteSaveOrgDetailsBloc
    extends Bloc<RemoteSaveOrgDetailsEvent, RemoteSaveOrgDetailsState> {
  String? orgid;
  String? email;
  String? empid;
  int? compid;
  int? edit;
  int? id;
  final SaveOrgDetailsUsecase _saveOrgDetailsUseCase;

  RemoteSaveOrgDetailsBloc(this._saveOrgDetailsUseCase)
      : super(const RemoteSaveOrgDetailsLoading()) {
    on<saveOrgDetails>(onSaveOrgDetails);

    on<OnChangeOrgid>(onChangeOrgid);
    on<OnChangeEmail>(onChangeEmail);
    on<OnChangeEmpid>(onChangeEmpid);
    on<OnChangeCompid>(onChangeCompid);
    on<OnChangeEdit>(onChangeEdit);
    on<OnChangeId>(onChangeId);
  }

  void onChangeOrgid(
      OnChangeOrgid event, Emitter<RemoteSaveOrgDetailsState> emit) async {

    orgid = event.orgid;
  }

  void onChangeEmail(
      OnChangeEmail event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    email = event.email;
  }

  void onChangeEmpid(
      OnChangeEmpid event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    empid = event.empid;
  }

  void onChangeCompid(
      OnChangeCompid event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    compid = event.compid;
  }

  void onChangeEdit(
      OnChangeEdit event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    edit = event.edit;
  }

  void onChangeId(
      OnChangeId event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    id = event.id;
  }

  void onSaveOrgDetails(
      saveOrgDetails event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    final dataState = await _saveOrgDetailsUseCase.saveOrgDetails(
        orgid, email, empid, compid, edit, id);
    if (dataState is DataSuccess) {
      emit(RemoteSaveOrgDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveOrgDetailsError(dataState.error!));
      print(dataState);
    }
  }
}
