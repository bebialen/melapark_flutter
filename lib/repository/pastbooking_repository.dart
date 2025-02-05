//its just a abstract class
//real implementation is in data layer

import 'package:parkochi/core/resources/data_state.dart';

import '../models/pastbooking_model.dart';

abstract class PastBookingsRepository {
  Future<DataState<PastBookingDetailsApiResponse>> getPastBookings();
}
