import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/notification_model.dart';

abstract class RemoteNotificationState extends Equatable {
  final NotificationApiResponse? notificationApiResponse;
  final DioException? error;
  const RemoteNotificationState({this.notificationApiResponse, this.error});

  @override
  List<Object> get props => [notificationApiResponse!, error!];
}

class RemoteNotificationLoading extends RemoteNotificationState {
  const RemoteNotificationLoading();
}

class RemoteNotificationDone extends RemoteNotificationState {
  const RemoteNotificationDone(NotificationApiResponse notification)
      : super(notificationApiResponse: notification);
}

class RemoteNotificationError extends RemoteNotificationState {
  const RemoteNotificationError(DioException error) : super(error: error);
}
