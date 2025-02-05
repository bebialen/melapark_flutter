import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/models/notification_model.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';
import '../notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final BookingsService _notificationApiService;
  NotificationRepositoryImpl(this._notificationApiService);
  @override
  Future<DataState<NotificationApiResponse>> getNotification() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse =
          await _notificationApiService.getNotification(token: token);
      if (httpResponse.response.statusCode == HttpStatus.ok &&
          httpResponse.data.logCode.toString().endsWith('0')) {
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
