import '../core/resources/data_state.dart';
import '../models/extend_book_details.dart';

abstract class BookingExtendRepository {
  Future<DataState<ExtendBookDetailsApiResponse>> extendBookings(String? bookingId);

}