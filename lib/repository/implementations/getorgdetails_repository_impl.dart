import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';

import '../../models/getorgdetailsmodel.dart';
import '../getorgdetails_repository.dart';

class GetOrgDetailsRepositoryImpl implements GetOrgDetailsRepository {
  final BookingsService _getOrgDetailsService;
  GetOrgDetailsRepositoryImpl(this._getOrgDetailsService);
  @override
  Future<DataState<GetOrgDetailsApiResponse>> getOrgDetails() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse = await _getOrgDetailsService.getOrgDetails(
        token: token,
      );
      debugPrint('$httpResponse');
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        debugPrint('${DataSuccess(httpResponse.data)}');
        return DataSuccess(httpResponse.data);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            requestOptions: httpResponse.response.requestOptions,
            response: httpResponse.response,
            type: DioExceptionType.badResponse));
      }
    } on DioException catch (e) {
      debugPrint('DioException: $e');
      return DataFailed(e);
    }
  }
}
