import 'dart:io';
import 'package:dio/dio.dart';
import 'package:parkochi/core/constants/notificationconstants.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/models/post/ChangeVehicleDetailsResponseModel.dart';
import '../changevehicledetails_repository.dart';

class ChangeVehicleDetailsRepositoryImpl
    implements ChangeVehicleDetailsRepository {
  final BookingsService _ChangeVehicleDetailsApiService;
  Map<String, dynamic> requestBody = {
    "token": Token,

  };
  ChangeVehicleDetailsRepositoryImpl(this._ChangeVehicleDetailsApiService);
  @override
  Future<DataState<ChangeVehicleDetailsResponse>> changeVehicleDetails() async {
    try {
      final httpResponse =
          await _ChangeVehicleDetailsApiService.saveVehicleDetails();
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data as ChangeVehicleDetailsResponse);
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










