import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_event.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/saveorgdetails.dart';

class RemoteSaveOrgDetailsBloc
    extends Bloc<RemoteSaveOrgDetailsEvent, RemoteSaveOrgDetailsState> {
  final SaveOrgDetailsUsecase _saveOrgDetailsUseCase;

  RemoteSaveOrgDetailsBloc(this._saveOrgDetailsUseCase)
      : super(const RemoteSaveOrgDetailsLoading()) {
    on<saveOrgDetails>(onSaveOrgDetails);
  }

  void onSaveOrgDetails(saveOrgDetails event, Emitter<RemoteSaveOrgDetailsState> emit) async {
    final dataState = await _saveOrgDetailsUseCase.saveOrgDetails(
        event.token, event.orgid, event.email, event.empid, event.compid, event.edit,event.id );
    if (dataState is DataSuccess) {
      emit(RemoteSaveOrgDetailsDone(dataState.data!));
      print(dataState);
    }
    if (dataState is DataFailed) {
      emit(RemoteSaveOrgDetailsError(dataState.error!));
      print(dataState);
    }
    }
}