import 'package:winpark/core/resources/data_state.dart';

import '../entities/notification.dart';

abstract class NotificationRepository {
  Future<DataState<List<NotificationEntity>>> getNotification();
}
