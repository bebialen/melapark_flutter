import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/GetProfileDetails.dart';
import 'package:parkochi/models/post/ChangeVehicleDetailsResponseModel.dart';

import '../../models/post/log_code_model.dart';
import '../../models/post/savevehicledetails_response_model.dart';

abstract class RemoteSaveVehicleDetailsState {
  final SaveVehicleDetailsResponse? saveVehicleDetails;
  final LogCode? logCodes;
  final DioException? error;

  const RemoteSaveVehicleDetailsState(
      {this.saveVehicleDetails, this.error, this.logCodes});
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

class SaveVehicleDetailsNullError extends RemoteSaveVehicleDetailsState {
  final String errorMessage;

  const SaveVehicleDetailsNullError(this.errorMessage) : super();
}

class SaveVehicleDetailsValidation extends RemoteSaveVehicleDetailsState {
  final String message;

  const SaveVehicleDetailsValidation(this.message) : super();
}

class SaveVehicleDetailsFormValidation extends RemoteSaveVehicleDetailsState {
  final String message;

  const SaveVehicleDetailsFormValidation(this.message) : super();
}
