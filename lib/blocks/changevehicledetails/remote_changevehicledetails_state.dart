import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/GetProfileDetails.dart';
import 'package:parkochi/models/post/ChangeVehicleDetailsResponseModel.dart';

abstract class RemoteChangeVehicleDetailsState extends Equatable {
  final ChangeVehicleDetailsResponse? changeVehicleDetails;
  final DioException? error;
  const RemoteChangeVehicleDetailsState({this.changeVehicleDetails, this.error});

  @override
  List<Object> get props => [changeVehicleDetails!, error!];
}

class RemoteChangeVehicleDetailsLoading extends RemoteChangeVehicleDetailsState {
  const RemoteChangeVehicleDetailsLoading();
}

class RemoteChangeVehicleDetailsDone extends RemoteChangeVehicleDetailsState {
  const RemoteChangeVehicleDetailsDone(
      ChangeVehicleDetailsResponse changeVehicleDetails)
      : super(changeVehicleDetails: changeVehicleDetails);
}

class RemoteChangeVehicleDetailsError extends RemoteChangeVehicleDetailsState {
  const RemoteChangeVehicleDetailsError(DioException error) : super(error: error);
}
