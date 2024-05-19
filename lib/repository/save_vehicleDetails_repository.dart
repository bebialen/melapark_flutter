import 'package:winpark/models/post/savevehicledetails_response_model.dart';

import '../core/resources/data_state.dart';

abstract class SaveVehicleDetailsRepository {
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails(
    String? vehtype,
    String? segment,
    String? vehno,
    int? isprimary,
    int? isowner,
      int? edit,
      int?id
  );
}
