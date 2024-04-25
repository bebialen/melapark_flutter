

import 'package:winpark/repository/save_vehicleDetails_repository.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../models/GetProfileDetails.dart';
import '../models/post/ChangeVehicleDetailsResponseModel.dart';
import '../repository/changevehicledetails_repository.dart';

class ChangeVehicleDetailsUsecase
    implements UseCase<DataState<ChangeVehicleDetailsResponse>, void> {
  final ChangeVehicleDetailsRepository _changeVehicleDetailsEntityRepository;

  ChangeVehicleDetailsUsecase(this._changeVehicleDetailsEntityRepository);

  @override
  Future<DataState<ChangeVehicleDetailsResponse>> call({void params}) {
    return _changeVehicleDetailsEntityRepository.changeVehicleDetails();
  }
}