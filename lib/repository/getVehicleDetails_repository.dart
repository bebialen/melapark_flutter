import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/get_vehicledetails_model.dart';

abstract class GetVehicleDetailsRepository {
  Future<DataState<VehicleResponse>> getVehicleDetails();
}

