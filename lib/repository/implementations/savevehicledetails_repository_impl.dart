import 'dart:html';

import 'package:dio/dio.dart';

import '../../core/constants/notificationconstants.dart';
import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/get_vehicledetails_model.dart';
import '../../models/post/savevehicledetails_response_model.dart';
import '../save_vehicleDetails_repository.dart';

class SaveVehicleDetailsRepositoryImpl
    implements SaveVehicleDetailsRepository {
  final BookingsService _SaveVehicleDetailsApiService;
  Map<String, dynamic> requestBody = {
    "token": Token,
    // "vehtype": ,
    // "vehno": ,
    // "vehmake",
    // "vehmodel": "Corolla",
  };
  SaveVehicleDetailsRepositoryImpl(this._SaveVehicleDetailsApiService);
  @override
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails() async {
    try {
      final httpResponse =
      await _SaveVehicleDetailsApiService.saveVehicleDetails(requestBody);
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