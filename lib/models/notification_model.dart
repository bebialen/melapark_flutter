import 'post/log_code_model.dart';

class Notification {
  final int id;
  final String custId;
  final String notificationType;
  final String message;
  final String createdDate;
  final String? action;

  Notification({
    required this.id,
    required this.custId,
    required this.notificationType,
    required this.message,
    required this.createdDate,
    this.action,
  });

  factory Notification.fromJson(Map<String, dynamic> json) {
    return Notification(
      id: json['id'],
      custId: json['custid'],
      notificationType: json['notificationtype'],
      message: json['message'],
      createdDate: json['createddate'],
      action: json['action'],
    );
  }
}

class NotificationApiResponse {
  final bool status;
  final List<dynamic> response;

  NotificationApiResponse({
    required this.status,
    required this.response,
  });

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  factory NotificationApiResponse.fromJson(Map<String, dynamic> json) {
    return NotificationApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<Notification> get notifications {
    final List<dynamic> notificationJson = response[1];
    return notificationJson.map((json) => Notification.fromJson(json)).toList();
  }
}
