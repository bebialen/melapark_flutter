import 'package:winpark/features/notifications/domain/entities/notification.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    int? id,
    String? notificationType,
    String? message,
    String? createdDate,
    String? action,
  }): super(id: id, notificationType: notificationType, message: message, createdDate: createdDate, action: action);

  factory NotificationModel.fromJson(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id']  ?? "",
      notificationType: map['notificationtype']  ?? "",
      message: map['message']  ?? "",
      createdDate: map['createddate']  ?? "",
      action: map['action']  ?? "",
    );
  }
}

