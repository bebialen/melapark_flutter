import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../models/post/ChangeVehicleDetailsResponseModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
import '../repository/changevehicledetails_repository.dart';
import '../repository/save_vehicleDetails_repository.dart';

class SaveVehicleDetailsUsecase implements UseCase<DataState<SaveVehicleDetailsResponse>, void> {
  final SaveVehicleDetailsRepository _saveVehicleDetailsEntityRepository;

  SaveVehicleDetailsUsecase(this._saveVehicleDetailsEntityRepository);

  @override
  Future<DataState<SaveVehicleDetailsResponse>> call({void params}) {
    return _saveVehicleDetailsEntityRepository.saveVehicleDetails();
  }
}