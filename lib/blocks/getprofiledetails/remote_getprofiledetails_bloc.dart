import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/usecases/getprofileDetails.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_state.dart';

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
      emit(RemoteGetProfileDetailsDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteGetProfileDetailsError(dataState.error!));
    }
  }
}
