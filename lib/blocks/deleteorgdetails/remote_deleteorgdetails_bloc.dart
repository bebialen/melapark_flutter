import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_state.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'package:winpark/core/resources/data_state.dart';
import '../../usecases/deleteorgdetails.dart';

class RemoteDeleteOrgDetailsBloc
    extends Bloc<RemoteDeleteOrgDetailsEvent, RemoteDeleteOrgDetailsState> {
  int? id;

  final DeleteOrgDetailsUsecase _deleteOrgDetailsUseCase;
  RemoteDeleteOrgDetailsBloc(this._deleteOrgDetailsUseCase)
      : super(const RemoteDeleteOrgDetailsLoading()) {
    on<OnChangeIds>(onChangeIds);
    on<DeleteOrgDetailsEvent>(onDeleteOrgDetails);
  }
  void onChangeIds(OnChangeIds event,
      Emitter<RemoteDeleteOrgDetailsState> emit) async {
    print(event.id);
    id=event.id;

  }

  void onDeleteOrgDetails(
      DeleteOrgDetailsEvent event, Emitter<RemoteDeleteOrgDetailsState> emit) async {
    final dataState = await _deleteOrgDetailsUseCase.deleteOrgDetails(id);
    if (dataState is DataSuccess) {
      emit(RemoteDeleteOrgDetailsDone(dataState.data!));
      print(dataState.data.toString());
      print(dataState.data?.response.toString());
    }
    if (dataState is DataSuccess) {
      emit(RemoteDeleteOrgDetailsLoading());
      print(dataState);
    }
    if (dataState is DataFailed) {

      emit(RemoteDeleteOrgDetailsError(dataState.error!));
    }
  }
}
