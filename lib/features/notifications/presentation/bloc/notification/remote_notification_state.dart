import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/notification.dart';

abstract class RemoteNotificationState extends Equatable {
  final List<NotificationEntity>? notification;
  final DioException? error;
  const RemoteNotificationState({this.notification, this.error});

  @override
  List<Object> get props => [notification!, error!];
}

class RemoteNotificationLoading extends RemoteNotificationState {
  const RemoteNotificationLoading();
}

class RemoteNotificationDone extends RemoteNotificationState {
  const RemoteNotificationDone(List<NotificationEntity> notification)
      : super(notification: notification);
}

class RemoteNotificationError extends RemoteNotificationState {
  const RemoteNotificationError(DioException error) : super(error: error);
}
