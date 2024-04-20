import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/notification_model.dart';
import '../notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final BookingsService _notificationApiService;
  NotificationRepositoryImpl(this._notificationApiService);
  @override
  Future<DataState<NotificationApiResponse>> getNotification() async {
    try {
      final httpResponse =
          await _notificationApiService.getNotification(token: Token);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
