import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/post/ChangeVehicleDetailsResponseModel.dart';

abstract class ChangeVehicleDetailsRepository {
  Future<DataState<ChangeVehicleDetailsResponse>> changeVehicleDetails();
}

//save vehicle details


