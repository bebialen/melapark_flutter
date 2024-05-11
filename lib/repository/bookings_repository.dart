//its just a abstract class
//real implementation is in data layer

import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/pre_book_details.dart';
import 'package:winpark/models/pre_book_timing.dart';

abstract class BookingsRepository {
  Future<DataState<BookingDetailsApiResponse>> getCurrentBookings();

  Future<DataState<PreBookDetailsApiResponse>> getPreBookDeatils(
      String parkingSpaceId);
  Future<DataState<PrebookTimingApiResponse>> getPrebookTiming();
}
