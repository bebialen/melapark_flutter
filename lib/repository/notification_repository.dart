import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/notification.dart';
import 'package:winpark/models/notification_model.dart';

abstract class NotificationRepository {
  Future<DataState<NotificationApiResponse>> getNotification();
}
