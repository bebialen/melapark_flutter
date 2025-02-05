import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/getcompanydetails/remote_getcompanydetails_event.dart';
import 'package:parkochi/blocks/getcompanydetails/remote_getcompanydetails_state.dart';
import 'package:parkochi/core/resources/data_state.dart';

import '../../usecases/get_companydetails.dart';

class RemoteGetCompanyDetailsBloc
    extends Bloc<RemoteGetCompanyDetailsEvent, RemoteGetCompanyDetailsState> {
  final GetCompanyDetailsUseCase _getCompanyDetailsUseCase;

  RemoteGetCompanyDetailsBloc(this._getCompanyDetailsUseCase)
      : super(const RemoteGetCompanyDetailsLoading()) {
    on<getCompanyDetails>(onGetCompanyDetails);
  }

  void onGetCompanyDetails(getCompanyDetails event,
      Emitter<RemoteGetCompanyDetailsState> emit) async {
    final dataState = await _getCompanyDetailsUseCase.getData(event.orgid);
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteGetCompanyDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetCompanyDetailsError(dataState.error!));
    }
  }
}
