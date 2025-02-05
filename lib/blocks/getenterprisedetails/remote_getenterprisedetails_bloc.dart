import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_geteneterprisedetails_state.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import 'package:parkochi/core/resources/data_state.dart';

import '../../usecases/get_enterprisedetails.dart';


class RemoteGetEnterpriseDetailsBloc
    extends Bloc<RemoteGetEnterpriseDetailsEvent, RemoteGetEnterpriseDetailsState> {
  final GetEnterpriseDetailsUseCase _getEnterpriseDetailsUseCase;

  RemoteGetEnterpriseDetailsBloc(this._getEnterpriseDetailsUseCase)
      : super(const RemoteGetEnterpriseDetailsLoading()) {
    on<GetEnterpriseDetails>(onGetEnterpriseDetails);
  }

  void onGetEnterpriseDetails(GetEnterpriseDetails event,
      Emitter<RemoteGetEnterpriseDetailsState> emit) async {
    final dataState = await _getEnterpriseDetailsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetEnterpriseDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetEnterpriseDetailsError(dataState.error!));
    }
  }
}
