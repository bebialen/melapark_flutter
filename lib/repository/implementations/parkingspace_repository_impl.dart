import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../parkingspace_repository.dart';

class ParkingspaceImpl implements ParkingspaceRepository {
  final BookingsService _parkingspaceAPIService;

  ParkingspaceImpl(this._parkingspaceAPIService);

  @override
  Future<DataState<BookingApiResponse>> getParkingspace(
      String? lat, String? lng) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _parkingspaceAPIService.getParkingspace(
          token: token, lat: lat, lng: lng);

      if (httpResponse.response.statusCode == HttpStatus.ok &&
          httpResponse.data.logCode.toString().endsWith('0')) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            response: httpResponse.response,
            type: DioExceptionType.badResponse,
            requestOptions: httpResponse.response.requestOptions));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
