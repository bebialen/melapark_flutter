import 'package:parkochi/models/post/BookingCancelModel.dart';
import 'package:parkochi/models/post/BookingConfirmModel.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routeDetails.model.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routes.model.dart';
import 'package:parkochi/screens/ValueAddedServices/repository/valueAddedService.Repository.dart';
import 'package:parkochi/screens/ValueAddedServices/valueaddedService.apiService.dart';

import '../../../core/resources/data_state.dart';
import '../../../models/post/BookingStartedModel.dart';


import 'dart:io';

import 'package:dio/dio.dart';
import 'package:parkochi/core/crypto_helper.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/auth_data_source/auth_api_service.dart';
import 'package:parkochi/features/auth/domain/repository/auth_repository.dart';
import 'package:parkochi/models/google_register_response.dart';
import 'package:parkochi/models/post/LoginModel.dart';
import 'package:parkochi/models/post/RegisterModel.dart';
import 'package:parkochi/models/post/VerifyOtpModel.dart';
import 'package:parkochi/models/verify_otp_response.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

class ValueAddedServiceRepositoryImpl implements ValueAddedServiceRepository {
  final VASService vasService;

  ValueAddedServiceRepositoryImpl(this.vasService);

  @override
  Future<DataState<List<RouteModel>>> getRoutes() async {
    try {
      final httpResponse = await vasService.getRoutes();

      if (httpResponse.response.statusCode == HttpStatus.ok) {
        // final data = (httpResponse.data as List)
        //     .map((e) => RouteModel.fromJson(e))
        //     .toList();

        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
          error: httpResponse.response.statusMessage,
          requestOptions: httpResponse.response.requestOptions,
          response: httpResponse.response,
          type: DioExceptionType.badResponse,
        ));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<RouteDetailsResponse>> getRouteDetails() async {
    try {
      final httpResponse = await vasService.getRouteDetails();

      if (httpResponse.response.statusCode == HttpStatus.ok) {
        // final data = RouteDetailsResponse.fromJson(httpResponse.data!);
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
          error: httpResponse.response.statusMessage,
          requestOptions: httpResponse.response.requestOptions,
          response: httpResponse.response,
          type: DioExceptionType.badResponse,
        ));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

}
