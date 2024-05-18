import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/booking_detail_model.dart';

import '../../models/post/DeleteOrgDetailsmodel.dart';

abstract class RemoteDeleteOrgDetailsState {
  final DeleteOrgDetailsResponse? deleteOrgDetailsResponse;
  final DioException? error;

  const RemoteDeleteOrgDetailsState(
      {this.deleteOrgDetailsResponse, this.error});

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
  class IdChanged extends RemoteDeleteOrgDetailsState {
  const IdChanged(String id) : super();
  }

  class SubmittingDelete extends RemoteDeleteOrgDetailsState {
  const SubmittingDelete() : super();

  }
