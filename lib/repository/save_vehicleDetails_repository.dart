
import 'package:winpark/models/post/savevehicledetails_response_model.dart';

import '../core/resources/data_state.dart';

abstract class SaveVehicleDetailsRepository {
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails();
}




// abstract class GetProfileDetailsRepository {
//   Future<DataState<ProfileResponse>> getProfileDetails();
// }
//
