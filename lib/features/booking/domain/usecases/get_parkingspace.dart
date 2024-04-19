import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/features/booking/domain/entities/parkingspace.dart';
import 'package:winpark/features/booking/domain/repository/parkingspace_repository.dart';

class GetParkingspaceUseCase implements UseCase<DataState<List<ParkingspaceEntity>>,void>{

  final ParkingspaceRepository _parkingspaceRepository;

  GetParkingspaceUseCase(this._parkingspaceRepository);
  @override
  Future<DataState<List<ParkingspaceEntity>>> call({void params}) {
    return _parkingspaceRepository.getParkingspace();
  }

}