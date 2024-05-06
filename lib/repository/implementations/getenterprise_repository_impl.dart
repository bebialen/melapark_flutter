import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

import '../../data_sources/bookings_api_service.dart';
import '../../models/getenterprisedetailsmodel.dart';
import '../getenterprisedetails_repository.dart';

class GetEnterpriseRepositoryImpl implements GetEnterpriseDetailsRepository {
  final BookingsService _getenterprisedetailsservice;
  GetEnterpriseRepositoryImpl(this._getenterprisedetailsservice);
  @override
  Future<DataState<GetEnterpriseDetailsApiResponse>>
      getEnterpriseDetails() async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse =
          await _getenterprisedetailsservice.getEnterpriseDetails(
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
