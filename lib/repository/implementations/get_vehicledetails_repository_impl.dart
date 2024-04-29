import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';
import '../getProfileDetails_repository.dart';
import '../getVehicleDetails_repository.dart';

class GetVehicleDetailsRepositoryImpl implements GetVehicleDetailsRepository {
  final BookingsService _GetVehicleDetailsApiService;
  GetVehicleDetailsRepositoryImpl(this._GetVehicleDetailsApiService);
  @override
  Future<DataState<VehicleResponse>> getVehicleDetails() async {
    try {
      final httpResponse =
      await _GetVehicleDetailsApiService.getVehicleDetails(token: Token);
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
