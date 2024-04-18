
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../../../../core/constants/notificationconstants.dart';
import '../../models/Notification.dart';

part 'notification_api_service.g.dart';

@RestApi(baseUrl: BaseUrl)
abstract class NotificationApiService {
  factory NotificationApiService(Dio dio) = _NotificationApiService;

  @GET('/api/usr_getcurnotification')
  Future<HttpResponse<List<NotificationModel>>> getNotification({
    @Query("token") String? token,
  });
}
