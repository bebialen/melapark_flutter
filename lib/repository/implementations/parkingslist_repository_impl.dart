import 'dart:io';
import 'package:dio/dio.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/getparkingslist_model.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../../core/constants/constants.dart';
import '../parkingslist_repository.dart';

class GetParkingsListRepositoryImpl implements GetParkingsListRepository {
  final BookingsService _getParkingsListApiService;
  GetParkingsListRepositoryImpl(this._getParkingsListApiService);
  @override
  Future<DataState<ParkingsListResponse>> getParkingsList(
      String? token,
      String? lat,
      String? lng,
      String? orgId
      ) async {

    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      print('your token is ${token}');

      final httpResponse = await _getParkingsListApiService.getParkingsList(
          token: token, lat: lat, lng: lng, orgId: orgId);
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
