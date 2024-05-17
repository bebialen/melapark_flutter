import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../models/getcompanydetailsmodel.dart';

abstract class RemoteGetCompanyDetailsState {
  final GetCompanyDetailsApiResponse? getCompanyDetailsApiResponse;
  final DioException? error;
  const RemoteGetCompanyDetailsState(
      {this.getCompanyDetailsApiResponse, this.error});
}

class RemoteGetCompanyDetailsLoading extends RemoteGetCompanyDetailsState {
  const RemoteGetCompanyDetailsLoading();
}

class RemoteGetCompanyDetailsDone extends RemoteGetCompanyDetailsState {
  const RemoteGetCompanyDetailsDone(
      GetCompanyDetailsApiResponse getCompanyDetails)
      : super(getCompanyDetailsApiResponse: getCompanyDetails);
}

class RemoteGetCompanyDetailsError extends RemoteGetCompanyDetailsState {
  const RemoteGetCompanyDetailsError(DioException error) : super(error: error);
}
