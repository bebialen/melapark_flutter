import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';

import '../../data_sources/bookings_api_service.dart';
import '../../models/getcompanydetailsmodel.dart';
import '../getcompanydetails_repository.dart';

class GetCompanyDetailsRepositoryImpl implements GetCompanyDetailsRepository {
  final BookingsService _getcompanydetailsservice;
  GetCompanyDetailsRepositoryImpl(this._getcompanydetailsservice);
  @override
  Future<DataState<GetCompanyDetailsApiResponse>> getCompanyDetails(
      String orgId) async {
    try {
      final token = await SharedPreferencesHelper.getLoginToken();

      final httpResponse = await _getcompanydetailsservice.getCompanyDetails(
        token: token,
        orgid: orgId,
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
