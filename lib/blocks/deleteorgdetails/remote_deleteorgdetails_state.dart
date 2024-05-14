import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/booking_detail_model.dart';

import '../../models/post/DeleteOrgDetailsmodel.dart';

abstract class RemoteDeleteOrgDetailsState extends Equatable {
  final DeleteOrgDetailsResponse? deleteOrgDetailsResponse;
  final DioException? error;
  const RemoteDeleteOrgDetailsState({this.deleteOrgDetailsResponse, this.error});

  @override
  List<Object> get props => [deleteOrgDetailsResponse!, error!];
}

class RemoteDeleteOrgDetailsLoading extends RemoteDeleteOrgDetailsState {
  const RemoteDeleteOrgDetailsLoading();
}

class RemoteDeleteOrgDetailsDone extends RemoteDeleteOrgDetailsState {
  const RemoteDeleteOrgDetailsDone(DeleteOrgDetailsResponse deleteOrgDetails)
      : super(deleteOrgDetailsResponse: deleteOrgDetails);
}

class RemoteDeleteOrgDetailsError extends RemoteDeleteOrgDetailsState {
  const RemoteDeleteOrgDetailsError(DioException error) : super(error: error);
}
