import 'package:parkochi/models/booking_model.dart';

import '../core/resources/data_state.dart';

abstract class ParkingspaceRepository {
  Future<DataState<BookingApiResponse>> getParkingspace(
      String? lat, String? lng);
}
