import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../../domain/entity/getprofiledetailsentity.dart';


abstract class RemoteGetProfileDetailsState extends Equatable {
  final List<GetProfileDetailsEntity>? getProfileDetails;
  final DioException? error;
  const RemoteGetProfileDetailsState({this.getProfileDetails, this.error});

  @override
  List<Object> get props => [getProfileDetails!, error!];
}

class RemoteGetProfileDetailsLoading extends RemoteGetProfileDetailsState {
  const RemoteGetProfileDetailsLoading();
}

class RemoteGetProfileDetailsDone extends RemoteGetProfileDetailsState {
  const RemoteGetProfileDetailsDone(List<GetProfileDetailsEntity> getProfileDetails)
      : super(getProfileDetails: getProfileDetails);
}

class RemoteGetProfileDetailsError extends RemoteGetProfileDetailsState {
  const RemoteGetProfileDetailsError(DioException error) : super(error: error);
}
