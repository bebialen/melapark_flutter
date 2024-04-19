import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/features/notifications/domain/entities/notification.dart';
import 'package:winpark/features/notifications/domain/repository/notification_repository.dart';

class GetNotificationUsecase
    implements UseCase<DataState<List<NotificationEntity>>,void> {
   final NotificationRepository _notificationRepository;

  GetNotificationUsecase(this._notificationRepository);

  @override
  Future<DataState<List<NotificationEntity>>> call({void params}) {
return _notificationRepository.getNotification();
  }

}