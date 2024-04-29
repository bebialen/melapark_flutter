import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/core/resources/data_state.dart';

import '../../data_sources/bookings_api_service.dart';
import '../../models/getcompanydetailsmodel.dart';
import '../../models/getenterprisedetailsmodel.dart';
import '../getcompanydetails_rpository.dart';
import '../getenterprisedetails_repository.dart';


class GetCompanyDetailsRepositoryImpl implements GetCompanyDetailsRepository {
  final BookingsService _getcompanydetailsservice;
  GetCompanyDetailsRepositoryImpl(this._getcompanydetailsservice);
  @override
  Future<DataState<GetCompanyDetailsApiResponse>> getCompanyDetails() async {
    try {
      final httpResponse = await _getcompanydetailsservice.getCompanyDetails(
        token: tokenKey,
        orgid: OrgId,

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
