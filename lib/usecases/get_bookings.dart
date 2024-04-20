import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/repository/bookings_repository.dart';

class GetBookingsUseCase
    implements UseCase<DataState<BookingDetailsApiResponse>, void> {
  final BookingsRepository _bookingsRepository;

  GetBookingsUseCase(this._bookingsRepository);
  @override
  Future<DataState<BookingDetailsApiResponse>> call({void params}) {
    return _bookingsRepository.getCurrentBookings();
  }
}
