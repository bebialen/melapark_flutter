import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/notification_model.dart';
import 'package:winpark/repository/notification_repository.dart';

class GetNotificationUsecase
    implements UseCase<DataState<NotificationApiResponse>, void> {
  final NotificationRepository _notificationRepository;

  GetNotificationUsecase(this._notificationRepository);

  @override
  Future<DataState<NotificationApiResponse>> call({void params}) {
    return _notificationRepository.getNotification();
  }
}
