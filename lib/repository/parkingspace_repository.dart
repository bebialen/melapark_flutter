import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/getparkingspaces_model.dart';

import '../core/resources/data_state.dart';

abstract class GetParkingSpacesRepository {
  Future<DataState<ParkingSpacesResponse>> getParkingSpaces();
}
