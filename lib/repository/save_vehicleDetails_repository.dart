
import 'package:winpark/models/post/savevehicledetails_response_model.dart';

import '../core/resources/data_state.dart';

abstract class SaveVehicleDetailsRepository {
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails(
      String? token, String?vehtype, String?vehmake, String?vehmodel, int?isprimary, int?isowner, String?segment
      );
}






