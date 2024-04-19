import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/booking/data/models/parkingspace.dart';
import '../../domain/repository/parkingspace_repository.dart';
import '../data_sources/remote/parkingspace_api_service.dart';

class ParkingspaceImpl implements ParkingspaceRepository {

  final ParkingspaceAPIService _ParkingspaceAPIService;

  ParkingspaceImpl(this._ParkingspaceAPIService);

  @override
  Future<DataState<List<ParkingspaceModel>>> getParkingspace() async {
    try {
      final httpResponse = await _ParkingspaceAPIService.getParkingspace(
        token: tokenKey,
        lat: latQuery,
        lng: lngQuery,
      );

      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(
            DioError(
                error: httpResponse.response.statusMessage,
                response: httpResponse.response,
                type: DioErrorType.badResponse,
                requestOptions: httpResponse.response.requestOptions
            )
        );
      }
    }on DioError catch(e){
      return DataFailed(e);
  }
  }

}