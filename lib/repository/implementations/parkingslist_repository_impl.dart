import 'dart:io';
import 'package:dio/dio.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/models/getparkingslist_model.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';
import '../../core/constants/constants.dart';
import '../parkingslist_repository.dart';

class GetParkingsListRepositoryImpl implements GetParkingsListRepository {
  final BookingsService _getParkingsListApiService;
  GetParkingsListRepositoryImpl(this._getParkingsListApiService);
  @override
  Future<DataState<ParkingsListResponse>> getParkingsList(
      String? lat, String? lng, String? orgId) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse = await _getParkingsListApiService.getParkingsList(
          token: token, lat: lat, lng: lng, orgId: orgId);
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
