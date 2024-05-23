import 'dart:io';

import 'package:dio/dio.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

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
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails(
      String? vehtype,
      String? segment,
      String? vehno,
      int? isprimary,
      int? isowner,
// <<<<<<< HEAD
//       int? edit,
//       int?id
// =======
      int? edit,
      int? id,
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
      ) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

// <<<<<<< HEAD
//       final httpResponse = await _SaveVehicleDetailsApiService.saveVehicleDetails(
//         token: token,
//         vehtype: vehtype,
//         segment: segment,
//         vehno: vehno,
//         isprimary: isprimary,
//         isowner: isowner,
//         edit:edit,
//         id:id
//       );
// =======
      final httpResponse =
      await _SaveVehicleDetailsApiService.saveVehicleDetails(
          token: token,
          vehtype: vehtype,
          segment: segment,
          vehno: vehno,
          isprimary: isprimary,
          isowner: isowner,
          edit: edit,
          id: id);
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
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
