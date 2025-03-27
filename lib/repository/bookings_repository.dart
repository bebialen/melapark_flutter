//its just a abstract class
//real implementation is in data layer

import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/models/booking_detail_model.dart';
import 'package:parkochi/models/pre_book_details.dart';
import 'package:parkochi/models/pre_book_timing.dart';

abstract class BookingsRepository {
  Future<DataState<BookingDetailsApiResponse>> getCurrentBookings();

  Future<DataState<PreBookDetailsApiResponse>> getPreBookDeatils(
      String parkingSpaceId);
  Future<DataState<PrebookTimingApiResponse>> getPrebookTiming();

}
