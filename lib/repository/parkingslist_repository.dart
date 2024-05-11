import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/getparkingslist_model.dart';

import '../core/resources/data_state.dart';

abstract class GetParkingsListRepository {
  Future<DataState<ParkingsListResponse>> getParkingsList(String? token,String? lat,String? lng,String? orgId);
}
