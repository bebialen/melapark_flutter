import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/getparkingslist_model.dart';
import 'package:winpark/repository/parkingspace_repository.dart';

import '../repository/parkingslist_repository.dart';

class GetParkingsListUseCase {
  final GetParkingsListRepository _parkingsListRepository;

  GetParkingsListUseCase(this._parkingsListRepository);

  @override
  Future<DataState<ParkingsListResponse>> getParkingsList(String? token,String? lat,String? lng,String? orgId) {
    return _parkingsListRepository.getParkingsList(token,lat,lng,orgId);
  }


}
