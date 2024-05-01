import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../models/getenterprisedetailsmodel.dart';
import '../../models/getorgdetailsmodel.dart';

abstract class RemoteGetEnterpriseDetailsState extends Equatable {
  final GetEnterpriseDetailsApiResponse? getEnterpriseDetailsApiResponse;
  final DioException? error;
  const RemoteGetEnterpriseDetailsState({this.getEnterpriseDetailsApiResponse, this.error});

  @override
  List<Object> get props => [getEnterpriseDetailsApiResponse!, error!];
}

class RemoteGetEnterpriseDetailsLoading extends RemoteGetEnterpriseDetailsState {
  const RemoteGetEnterpriseDetailsLoading();
}

class RemoteGetEnterpriseDetailsDone extends RemoteGetEnterpriseDetailsState {
  const RemoteGetEnterpriseDetailsDone(
      GetEnterpriseDetailsApiResponse getEnterpriseDetails)
      : super(getEnterpriseDetailsApiResponse: getEnterpriseDetails);
}

class RemoteGetEnterpriseDetailsError extends RemoteGetEnterpriseDetailsState {
  const RemoteGetEnterpriseDetailsError(DioException error) : super(error: error);
}
