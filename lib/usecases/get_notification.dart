import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/notification_model.dart';
import 'package:parkochi/repository/notification_repository.dart';

class GetNotificationUsecase
    implements UseCase<DataState<NotificationApiResponse>, void> {
  final NotificationRepository _notificationRepository;

  GetNotificationUsecase(this._notificationRepository);

  @override
  Future<DataState<NotificationApiResponse>> call({void params}) {
    return _notificationRepository.getNotification();
  }
}
