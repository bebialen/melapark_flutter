import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/saveorgdetails/remote_saveorgdetails_event.dart';
import 'package:parkochi/blocks/saveorgdetails/remote_saveorgdetails_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
import '../../usecases/saveorgdetails.dart';

class RemoteSaveOrgDetailsBloc
    extends Bloc<RemoteSaveOrgDetailsEvent, RemoteSaveOrgDetailsState> {
  String? orgid;
  String? email;
  String? orgName;
  String? compName;
  String? empid;
  int? compid;
  int? edit;
  int? id;
  final SaveOrgDetailsUsecase _saveOrgDetailsUseCase;

  RemoteSaveOrgDetailsBloc(this._saveOrgDetailsUseCase)
      : super(const RemoteSaveOrgDetailsLoading()) {
    on<saveOrgDetails>(onSaveOrgDetails);

    on<OnChangeOrgid>(onChangeOrgid);
    on<OnChangeOrgName>(onChangeOrgName);
    on<OnChangeEmail>(onChangeEmail);
    on<OnChangeEmpid>(onChangeEmpid);
    on<OnChangeCompName>(onChangeCompName);
    on<OnChangeCompid>(onChangeCompid);
    on<OnChangeId>(onChangeId);
  }

  void onChangeOrgid(
      OnChangeOrgid event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    orgid = event.orgid;
  }

  void onChangeOrgName(
      OnChangeOrgName event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    orgName = event.orgName;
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

  void onChangeCompName(
      OnChangeCompName event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    compName = event.compName;
  }

  void onChangeId(
      OnChangeId event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    id = event.id;
    edit = event.id != null ? 1 : 0;
  }

  void onSaveOrgDetails(
      saveOrgDetails event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    emit(const RemoteSaveOrgDetailsLoading());
    final dataState = await _saveOrgDetailsUseCase.saveOrgDetails(
        orgid, email, empid, compid, edit, id);

    if (dataState is DataSuccess) {
      if (dataState.data?.response[0][0]['_logcode'] == 1073) {
        emit(const RemoteSaveOrgExist());
      } else if (dataState.data?.response[0][0]['_logcode'] == 1074) {
        emit(const RemoteSaveOrgEmailexist());
      } else {
        emit(RemoteSaveOrgDetailsDone(dataState.data!));
      }
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveOrgDetailsError(dataState.error!));
    }
  }
}
