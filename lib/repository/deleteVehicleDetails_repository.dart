
import '../core/resources/data_state.dart';
import '../models/post/deleteVehicleDetailsModel.dart';

abstract class DeleteVehicleDetailsRepository {
  Future<DataState<DeleteVehicleDetailsResponse>> deleteVehicleDetails(
      int? id,
      );
}
