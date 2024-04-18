import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/daily_news/domain/entities/article.dart';

import '../entities/notification.dart';

abstract class NotificationRepository {
  Future<DataState<List<NotificationEntity>>> getNotification();
}
