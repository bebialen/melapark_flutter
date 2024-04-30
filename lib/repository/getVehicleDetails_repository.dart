import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';

abstract class GetVehicleDetailsRepository {
  Future<DataState<VehicleResponse>> getVehicleDetails();
}

