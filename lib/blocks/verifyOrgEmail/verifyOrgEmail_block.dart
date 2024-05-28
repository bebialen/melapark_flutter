import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/verifyOrgEmail/verifyOrgEmail_event.dart';
import 'package:winpark/blocks/verifyOrgEmail/verifyOrgEmail_state.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/blocks/notification/remote_notification_event.dart';
import 'package:winpark/blocks/notification/remote_notification_state.dart';

import '../../usecases/get_notification.dart';
import '../../usecases/verifyOrgEmail_usecase.dart';

class RemoteVerifyOrgEmailBloc
    extends Bloc<RemoteVerifyOrgEmailEvent, RemoteVerifyOrgEmailState> {
  final VerifyOrgEmailUsecase _verifyOrgEmailUseCase;

  RemoteVerifyOrgEmailBloc(this._verifyOrgEmailUseCase)
      : super(const RemoteVerifyOrgEmailLoading()) {
    on<VerifyOrgEmail>(onVerifyOrgEmail);
  }

  void onVerifyOrgEmail(
  VerifyOrgEmail event, Emitter<RemoteVerifyOrgEmailState> emit) async {
    final dataState = await _verifyOrgEmailUseCase.call();
    if (dataState is DataSuccess && dataState.data!.status) {
      emit(RemoteVerifyOrgEmailDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteVerifyOrgEmailError(dataState.error!));
    }
  }
}
