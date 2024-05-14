import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../models/post/saveOrgDetailsModel.dart';

abstract class RemoteSaveOrgDetailsState extends Equatable {
  final SaveOrgDetailsApiResponse? saveOrgDetails;
  final DioException? error;
  const RemoteSaveOrgDetailsState({this.saveOrgDetails, this.error});

  @override
  List<Object> get props => [saveOrgDetails!, error!];
}

class RemoteSaveOrgDetailsLoading extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgDetailsLoading();
}

class RemoteSaveOrgDetailsDone extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgDetailsDone(
      SaveOrgDetailsApiResponse saveOrgDetails)
      : super(saveOrgDetails: saveOrgDetails);
}

class RemoteSaveOrgDetailsError extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgDetailsError(DioException error) : super(error: error);
}
