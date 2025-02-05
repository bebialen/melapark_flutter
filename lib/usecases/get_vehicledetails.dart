import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/GetProfileDetails.dart';
import 'package:parkochi/models/get_vehicledetails_model.dart';
import 'package:parkochi/repository/getProfileDetails_repository.dart';
import 'package:parkochi/repository/getVehicleDetails_repository.dart';

class GetVehicleDetailsUsecase
    implements UseCase<DataState<VehicleResponse>, void> {
  final GetVehicleDetailsRepository _getVehicleEntityRepository;

  GetVehicleDetailsUsecase(this._getVehicleEntityRepository);

  @override
  Future<DataState<VehicleResponse>> call({void params}) {
    return _getVehicleEntityRepository.getVehicleDetails();
  }
}
