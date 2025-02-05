import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/core/constants/constants.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

import '../../core/constants/notificationconstants.dart';
import '../../core/resources/data_state.dart';
import '../../data_sources/bookings_api_service.dart';
import '../../models/get_vehicledetails_model.dart';
import '../../models/post/deleteVehicleDetailsModel.dart';
import '../../models/post/savevehicledetails_response_model.dart';
import '../deleteVehicleDetails_repository.dart';
import '../save_vehicleDetails_repository.dart';

class DeleteVehicleDetailsRepositoryImpl implements DeleteVehicleDetailsRepository {
  final BookingsService _DeleteVehicleDetailsApiService;

  DeleteVehicleDetailsRepositoryImpl(this._DeleteVehicleDetailsApiService);
  @override
  Future<DataState<DeleteVehicleDetailsResponse>> deleteVehicleDetails(

      int? id,
      ) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();
      final httpResponse =
      await _DeleteVehicleDetailsApiService.deleteVehicleDetails(
        token: token,
        id: id,
      );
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
