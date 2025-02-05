import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/models/post/RefundRequestedModel.dart';
import 'package:parkochi/repository/refundRequested_repository.dart';

import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../widgets/shared_pref_helper.dart';

class RefundRequestedRepositoryImpl extends RefundRequestedRepository {
  final BookingsService bookingsService;
  RefundRequestedRepositoryImpl(this.bookingsService);

  @override
  Future<DataState<RefundRequestedApiResponse>>refundRequested(
      String? bookingid,
      String? payid,
      String? amount,
      String? charges,
      String? canceltime) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await bookingsService.refundRequested(
          token: token,
          bookingid: bookingid,
          payid: payid,
          amount: amount,
          charges: charges,
          canceltime: canceltime);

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