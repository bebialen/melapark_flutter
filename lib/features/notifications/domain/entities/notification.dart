import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final int? id;
  final String? message;
  final String? notificationType;
  final String? createdDate;
  final String? action;

  const NotificationEntity({
    this.id,
    this.message,
    this.notificationType,
    this.createdDate,
    this.action,
  });

  @override
  List<Object?> get props {
    return [id, message, notificationType, createdDate, action];
  }
}
