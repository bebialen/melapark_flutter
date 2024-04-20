import 'package:equatable/equatable.dart';

class NotificationModel extends Equatable {
  final int? id;
  final String? message;
  final String? notificationType;
  final String? createdDate;
  final String? action;

  const NotificationModel({
    this.id,
    this.message,
    this.notificationType,
    this.createdDate,
    this.action,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'] ?? "",
      notificationType: map['notificationtype'] ?? "",
      message: map['message'] ?? "",
      createdDate: map['createddate'] ?? "",
      action: map['action'] ?? "",
    );
  }

  @override
  List<Object?> get props {
    return [id, message, notificationType, createdDate, action];
  }
}
