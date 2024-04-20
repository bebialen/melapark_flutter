import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/parkingspace.dart';
import 'package:winpark/repository/parkingspace_repository.dart';

class GetParkingspaceUseCase
    implements UseCase<DataState<List<ParkingspaceModel>>, void> {
  final ParkingspaceRepository _parkingspaceRepository;

  GetParkingspaceUseCase(this._parkingspaceRepository);
  @override
  Future<DataState<List<ParkingspaceModel>>> call({void params}) {
    return _parkingspaceRepository.getParkingspace();
  }
}
