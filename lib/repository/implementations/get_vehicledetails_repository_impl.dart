import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/models/get_vehicledetails_model.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';
import '../getVehicleDetails_repository.dart';

class GetVehicleDetailsRepositoryImpl implements GetVehicleDetailsRepository {
  final BookingsService _GetVehicleDetailsApiService;
  GetVehicleDetailsRepositoryImpl(this._GetVehicleDetailsApiService);
  @override
  Future<DataState<VehicleResponse>> getVehicleDetails() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse =
          await _GetVehicleDetailsApiService.getVehicleDetails(token: token);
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
