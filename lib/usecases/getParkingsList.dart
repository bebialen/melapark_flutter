import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/booking_model.dart';
import 'package:parkochi/models/getparkingslist_model.dart';
import 'package:parkochi/repository/parkingspace_repository.dart';

import '../repository/parkingslist_repository.dart';

class GetParkingsListUseCase {
  final GetParkingsListRepository _parkingsListRepository;

  GetParkingsListUseCase(this._parkingsListRepository);

  @override
  Future<DataState<ParkingsListResponse>> getParkingsList(
      String? lat, String? lng, String? orgId) {
    return _parkingsListRepository.getParkingsList(lat, lng, orgId);
  }
}
