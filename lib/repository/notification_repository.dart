import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/notification.dart';

abstract class NotificationRepository {
  Future<DataState<List<NotificationModel>>> getNotification();
}
