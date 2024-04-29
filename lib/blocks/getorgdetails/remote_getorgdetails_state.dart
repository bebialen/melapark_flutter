import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/GetProfileDetails.dart';

import '../../models/getorgdetailsmodel.dart';

abstract class RemoteGetOrgDetailsState extends Equatable {
  final GetOrgDetailsApiResponse? getOrgDetailsApiResponse;
  final DioException? error;
  const RemoteGetOrgDetailsState({this.getOrgDetailsApiResponse, this.error});

  @override
  List<Object> get props => [getOrgDetailsApiResponse!, error!];
}

class RemoteGetOrgDetailsLoading extends RemoteGetOrgDetailsState {
  const RemoteGetOrgDetailsLoading();
}

class RemoteGetOrgDetailsDone extends RemoteGetOrgDetailsState {
  const RemoteGetOrgDetailsDone(
      GetOrgDetailsApiResponse getOrgDetails)
      : super(getOrgDetailsApiResponse: getOrgDetails);
}

class RemoteGetOrgDetailsError extends RemoteGetOrgDetailsState {
  const RemoteGetOrgDetailsError(DioException error) : super(error: error);
}
