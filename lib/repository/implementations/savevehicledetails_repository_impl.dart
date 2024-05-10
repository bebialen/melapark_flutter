

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/constants/constants.dart';

import '../../core/constants/notificationconstants.dart';
import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/get_vehicledetails_model.dart';
import '../../models/post/savevehicledetails_response_model.dart';
import '../save_vehicleDetails_repository.dart';

class SaveVehicleDetailsRepositoryImpl implements SaveVehicleDetailsRepository {
  final BookingsService _SaveVehicleDetailsApiService;

  SaveVehicleDetailsRepositoryImpl(this._SaveVehicleDetailsApiService);
  @override
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails(String? token, String?vehtype, String?vehmake, String?vehmodel, int?isprimary, int?isowner, String?segment) async {
    try {
      final httpResponse = await _SaveVehicleDetailsApiService.saveVehicleDetails(token: token,vehtype: vehtype, vehmake:vehmake, vehmodel: vehmodel,isprimary: isprimary, isowner: isowner, segment: segment );
      if (httpResponse.response.statusCode ==HttpStatus.ok) {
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