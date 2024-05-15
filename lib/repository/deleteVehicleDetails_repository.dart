import 'package:winpark/models/post/savevehicledetails_response_model.dart';

import '../core/resources/data_state.dart';

abstract class DeleteVehicleDetailsRepository {
  Future<DataState<DeleteVehicleDetailsResponse>> deleteVehicleDetails(
      int? id,
      );
}
