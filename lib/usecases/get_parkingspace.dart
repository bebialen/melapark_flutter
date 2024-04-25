import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/getparkingspaces_model.dart';
import 'package:winpark/repository/parkingspace_repository.dart';

class GetParkingSpacesUseCase implements UseCase<DataState<ParkingSpacesResponse>, void> {
  final GetParkingSpacesRepository _parkingSpacesRepository;

  GetParkingSpacesUseCase(this._parkingSpacesRepository);
  @override
  Future<DataState<ParkingSpacesResponse>> call({void params}) {
    return _parkingSpacesRepository.getParkingSpaces();
  }
}
