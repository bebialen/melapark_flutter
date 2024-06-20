import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/usecases/getprofileDetails.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';

class RemoteGetProfileDetailsBloc
    extends Bloc<RemoteGetProfileDetailsEvent, RemoteGetProfileDetailsState> {
  final GetProfileDetailsUsecase _getProfileDetailsUseCase;

  RemoteGetProfileDetailsBloc(this._getProfileDetailsUseCase)
      : super(const RemoteGetProfileDetailsLoading()) {
    on<getProfileDetails>(onGetProfileDetails);
  }

  void onGetProfileDetails(getProfileDetails event,
      Emitter<RemoteGetProfileDetailsState> emit) async {
    emit(RemoteGetProfileDetailsLoading());
    final dataState = await _getProfileDetailsUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      print('onGetProfileDetails-----${dataState.data?.response!.toString()}');
      emit(RemoteGetProfileDetailsDone(dataState.data!));
      print('===get profile details api is running==');
    }
    if (dataState is DataFailed) {
      emit(RemoteGetProfileDetailsError(dataState.error!));
    }
  }
}
