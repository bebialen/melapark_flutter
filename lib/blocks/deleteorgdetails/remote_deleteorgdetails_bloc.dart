import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';
import 'package:parkochi/blocks/deleteorgdetails/remote_deleteorgdetails_state.dart';
import 'package:parkochi/core/resources/data_state.dart';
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
  void onChangeIds(
      OnChangeIds event, Emitter<RemoteDeleteOrgDetailsState> emit) async {
    id = event.id;
  }


  void onDeleteOrgDetails(DeleteOrgDetailsEvent event,
      Emitter<RemoteDeleteOrgDetailsState> emit) async {
    emit(const RemoteDeleteOrgDetailsLoading());

    final dataState = await _deleteOrgDetailsUseCase.deleteOrgDetails(id);
    if (dataState is DataSuccess) {
      if (dataState.data?.response[0][0]['_logcode'] == 4052) {
        emit(const RemoteDeleteOrgBookingExist());
      } else {
        emit(RemoteDeleteOrgDetailsDone(dataState.data!));
      }
    }
    if (dataState is DataFailed) {
      emit(RemoteDeleteOrgDetailsError(dataState.error!));
    }
  }
}
