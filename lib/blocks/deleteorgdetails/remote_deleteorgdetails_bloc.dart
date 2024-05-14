import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/deleteorgdetails.dart';

class RemoteDeleteOrgDetailsBloc
    extends Bloc<RemoteDeleteOrgDetailsEvent, RemoteDeleteOrgDetailsState> {
  final DeleteOrgDetailsUsecase _deleteOrgDetailsUseCase;
  RemoteDeleteOrgDetailsBloc(this._deleteOrgDetailsUseCase)
      : super(const RemoteDeleteOrgDetailsLoading()) {
    on<DeleteOrgDetails>(onDeleteOrgDetails);
  }

  void onDeleteOrgDetails(
      DeleteOrgDetails event, Emitter<RemoteDeleteOrgDetailsState> emit) async {
    final dataState = await _deleteOrgDetailsUseCase.deleteOrgDetails(event.token, event.id);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteDeleteOrgDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteDeleteOrgDetailsError(dataState.error!));
    }
  }
}
