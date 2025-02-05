import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'package:parkochi/models/GetProfileDetails.dart';

import '../../models/get_vehicledetails_model.dart';

abstract class RemoteGetVehicleDetailsState extends Equatable {
  final VehicleResponse? getVehicleDetails;
  final DioException? error;
  const RemoteGetVehicleDetailsState({this.getVehicleDetails, this.error});

  @override
  List<Object?> get props => [getVehicleDetails!, error];
}

class RemoteGetVehicleDetailsLoading extends RemoteGetVehicleDetailsState {
  const RemoteGetVehicleDetailsLoading();
}

class RemoteGetVehicleDetailsDone extends RemoteGetVehicleDetailsState {
  const RemoteGetVehicleDetailsDone(
      VehicleResponse getVehicleDetails)
      : super(getVehicleDetails: getVehicleDetails);
}

class RemoteGetVehicleDetailsError extends RemoteGetVehicleDetailsState {
  const RemoteGetVehicleDetailsError(DioException error) : super(error: error);
}
