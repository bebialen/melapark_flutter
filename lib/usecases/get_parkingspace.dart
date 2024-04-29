import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/repository/parkingspace_repository.dart';

class GetParkingspaceUseCase
    implements UseCase<DataState<BookingApiResponse>, void> {
  final ParkingspaceRepository _parkingspaceRepository;

  GetParkingspaceUseCase(this._parkingspaceRepository);
  @override
  Future<DataState<BookingApiResponse>> call({void params}) {
    return _parkingspaceRepository.getParkingspace();
  }
}
