import '../core/resources/data_state.dart';
import '../models/post/savevehicledetails_response_model.dart';
import '../repository/deleteVehicleDetails_repository.dart';

class DeleteVehicleDetailsUsecase {
  final DeleteVehicleDetailsRepository _deleteVehicleDetailsEntityRepository;

  DeleteVehicleDetailsUsecase(this._deleteVehicleDetailsEntityRepository);

  @override
  Future<DataState<DeleteVehicleDetailsResponse>> deleteVehicleDetails(int? id) {
    return _deleteVehicleDetailsEntityRepository.deleteVehicleDetails(id);
  }
}
