import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';
import 'package:winpark/models/post/ChangeVehicleDetailsResponseModel.dart';

abstract class ChangeVehicleDetailsRepository {
  Future<DataState<ChangeVehicleDetailsResponse>> changeVehicleDetails();
}

//save vehicle details


