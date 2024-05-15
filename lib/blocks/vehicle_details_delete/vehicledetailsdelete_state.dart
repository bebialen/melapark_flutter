import 'package:dio/dio.dart';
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



class IdChanged extends RemoteDeleteVehicleDetailsState {
  const IdChanged(String id) : super();
}

class SubmittingDelete extends RemoteDeleteVehicleDetailsState {
  const SubmittingDelete() : super();


}


