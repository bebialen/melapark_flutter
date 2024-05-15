import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/post/ChangeVehicleDetailsResponseModel.dart';

import '../../models/post/savevehicledetails_response_model.dart';

abstract class RemoteDeleteVehicleDetailsState {
  final DeleteVehicleDetailsResponse? deleteVehicleDetails;
  final DioException? error;

  const RemoteDeleteVehicleDetailsState({this.deleteVehicleDetails, this.error});
}

class RemoteDeleteVehicleDetailsLoading extends RemoteDeleteVehicleDetailsState {
  const RemoteDeleteVehicleDetailsLoading();
}

class RemoteDeleteVehicleDetailsDone extends RemoteDeleteVehicleDetailsState {
  const RemoteDeleteVehicleDetailsDone(
      DeleteVehicleDetailsResponse deleteVehicleDetails)
      : super(deleteVehicleDetails: deleteVehicleDetails);
}

class RemoteDeleteVehicleDetailsError extends RemoteDeleteVehicleDetailsState {
  const RemoteDeleteVehicleDetailsError(DioException error) : super(error: error);
}


// class VehTypeChanged extends RemoteSaveVehicleDetailsState {
//   const VehTypeChanged(String vehType) : super();
// }

// class SubmittingVehicleForm extends RemoteSaveVehicleDetailsState {
//   const SubmittingVehicleForm() : super();
//
//
// }
