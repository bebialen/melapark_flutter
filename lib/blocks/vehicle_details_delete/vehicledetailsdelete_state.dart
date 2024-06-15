import 'package:dio/dio.dart';
import '../../models/post/deleteVehicleDetailsModel.dart';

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


class RemoteDeletedVehicleMessage extends RemoteDeleteVehicleDetailsState {
  final String message;

  const RemoteDeletedVehicleMessage(this.message);
}

class RemoteIsActiveBookingMessage extends RemoteDeleteVehicleDetailsState {
  final String message;

  const RemoteIsActiveBookingMessage(this.message);
}



class IdChanged extends RemoteDeleteVehicleDetailsState {
  const IdChanged(String id) : super();
}

class SubmittingDelete extends RemoteDeleteVehicleDetailsState {
  const SubmittingDelete() : super();


}


