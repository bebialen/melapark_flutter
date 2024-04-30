import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';
import 'package:winpark/repository/getProfileDetails_repository.dart';
import 'package:winpark/repository/getVehicleDetails_repository.dart';

class GetVehicleDetailsUsecase
    implements UseCase<DataState<VehicleResponse>, void> {
  final GetVehicleDetailsRepository _getVehicleEntityRepository;

  GetVehicleDetailsUsecase(this._getVehicleEntityRepository);

  @override
  Future<DataState<VehicleResponse>> call({void params}) {
    return _getVehicleEntityRepository.getVehicleDetails();
  }
}
