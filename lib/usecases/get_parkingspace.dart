import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/booking_model.dart';
import 'package:parkochi/repository/parkingspace_repository.dart';

class GetParkingspaceUseCase {
  final ParkingspaceRepository _parkingspaceRepository;

  GetParkingspaceUseCase(this._parkingspaceRepository);
  @override
  Future<DataState<BookingApiResponse>> getParkingspace(
      String lat, String? lng) {
    return _parkingspaceRepository.getParkingspace(lat, lng);
  }
}
