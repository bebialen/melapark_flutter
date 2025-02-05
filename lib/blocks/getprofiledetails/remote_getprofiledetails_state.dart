import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/GetProfileDetails.dart';

abstract class RemoteGetProfileDetailsState {
  final ProfileResponse? getProfileDetails;
  final DioException? error;
  const RemoteGetProfileDetailsState({this.getProfileDetails, this.error});
}

class RemoteGetProfileDetailsLoading extends RemoteGetProfileDetailsState {
  const RemoteGetProfileDetailsLoading();
}

class RemoteGetProfileDetailsDone extends RemoteGetProfileDetailsState {
  const RemoteGetProfileDetailsDone(ProfileResponse getProfileDetails)
      : super(getProfileDetails: getProfileDetails);
}

class RemoteGetProfileDetailsError extends RemoteGetProfileDetailsState {
  const RemoteGetProfileDetailsError(DioException error) : super(error: error);
}
