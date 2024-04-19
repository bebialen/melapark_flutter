


//its just a abstract class
//real implementation is in data layer

import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/booking/domain/entities/bookings.dart';

abstract class BookingsRepository{

  Future<DataState<List<BookingsEntity>>> getCurrentBookings();
}