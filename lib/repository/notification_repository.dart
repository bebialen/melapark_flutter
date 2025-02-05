import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/notification_model.dart';

abstract class NotificationRepository {
  Future<DataState<NotificationApiResponse>> getNotification();
}
