import 'package:parkochi/models/booking_model.dart';
import 'package:parkochi/models/getparkingslist_model.dart';

import '../core/resources/data_state.dart';

abstract class GetParkingsListRepository {
  Future<DataState<ParkingsListResponse>> getParkingsList(
      String? lat, String? lng, String? orgId);
}
