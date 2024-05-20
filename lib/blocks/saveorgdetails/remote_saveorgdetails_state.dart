import 'package:dio/dio.dart';

import '../../models/post/saveOrgDetailsModel.dart';

abstract class RemoteSaveOrgDetailsState {
  final SaveOrgDetailsApiResponse? saveOrgDetails;
  final DioException? error;
  const RemoteSaveOrgDetailsState({this.saveOrgDetails, this.error});
}

class RemoteSaveOrgDetailsLoading extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgDetailsLoading();
}

class RemoteSaveOrgDetailsDone extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgDetailsDone(SaveOrgDetailsApiResponse saveOrgDetails)
      : super(saveOrgDetails: saveOrgDetails);
}

class RemoteSaveOrgDetailsError extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgDetailsError(DioException error) : super(error: error);
}

class RemoteSaveOrgExist extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgExist();
}

class RemoteSaveOrgEmailexist extends RemoteSaveOrgDetailsState {
  const RemoteSaveOrgEmailexist();
}
