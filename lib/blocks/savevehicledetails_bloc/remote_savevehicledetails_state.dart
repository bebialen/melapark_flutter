import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/post/ChangeVehicleDetailsResponseModel.dart';

import '../../models/post/savevehicledetails_response_model.dart';

abstract class RemoteSaveVehicleDetailsState {
  final SaveVehicleDetailsResponse? saveVehicleDetails;
  final DioException? error;

  const RemoteSaveVehicleDetailsState({this.saveVehicleDetails, this.error});
}

class RemoteSaveVehicleDetailsLoading extends RemoteSaveVehicleDetailsState {
  const RemoteSaveVehicleDetailsLoading();
}

class RemoteSaveVehicleDetailsDone extends RemoteSaveVehicleDetailsState {
  const RemoteSaveVehicleDetailsDone(
      SaveVehicleDetailsResponse saveVehicleDetails)
      : super(saveVehicleDetails: saveVehicleDetails);
}

class RemoteSaveVehicleDetailsError extends RemoteSaveVehicleDetailsState {
  const RemoteSaveVehicleDetailsError(DioException error) : super(error: error);
}

class VehTypeChanged extends RemoteSaveVehicleDetailsState {
  const VehTypeChanged(String vehType) : super();
}



class SubmittingVehicleForm extends RemoteSaveVehicleDetailsState {
  const SubmittingVehicleForm() : super();


}

class SaveVehicleDetailsNullError extends RemoteSaveVehicleDetailsState{
  final String errorMessage;

  const SaveVehicleDetailsNullError(this.errorMessage): super();
}
