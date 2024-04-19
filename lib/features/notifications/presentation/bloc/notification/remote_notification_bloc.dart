import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/notifications/presentation/bloc/notification/remote_notification_event.dart';
import 'package:winpark/features/notifications/presentation/bloc/notification/remote_notification_state.dart';

import '../../../domain/usecases/get_notification.dart';

class RemoteNotificationBloc extends Bloc<RemoteNotificationEvent, RemoteNotificationState> {
  final GetNotificationUsecase _getNotificationUseCase;

  RemoteNotificationBloc(this._getNotificationUseCase)
      : super(const RemoteNotificationLoading()) {
    on<GetNotification>(onGetNotification);
  }

  void onGetNotification(
      GetNotification event, Emitter<RemoteNotificationState> emit) async {
    final dataState = await _getNotificationUseCase.call();
    if (dataState is DataSuccess && dataState.data!.isNotEmpty) {
      emit(RemoteNotificationDone(dataState.data!));
    }
    if (dataState is DataFailed) {
      emit(RemoteNotificationError(dataState.error!));
    }
  }
}
