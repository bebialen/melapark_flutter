import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_state.dart';
import 'package:winpark/core/resources/data_state.dart';

import '../../usecases/get_orgdetails.dart';


class RemoteGetOrgDetailsBloc
    extends Bloc<RemoteGetOrgDetailsEvent, RemoteGetOrgDetailsState> {
  final GetOrgDetailsUseCase _getOrgDetailsUseCase;

  RemoteGetOrgDetailsBloc(this._getOrgDetailsUseCase)
      : super(const RemoteGetOrgDetailsLoading()) {
    on<getOrgDetails>(onGetOrgDetails);
  }

  void onGetOrgDetails(getOrgDetails event,
      Emitter<RemoteGetOrgDetailsState> emit) async {
    final dataState = await _getOrgDetailsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetOrgDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetOrgDetailsError(dataState.error!));
    }
  }
}
