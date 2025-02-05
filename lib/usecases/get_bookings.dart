import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/booking_detail_model.dart';
import 'package:parkochi/repository/bookings_repository.dart';

class GetBookingsUseCase
    implements UseCase<DataState<BookingDetailsApiResponse>, void> {
  final BookingsRepository _bookingsRepository;

  GetBookingsUseCase(this._bookingsRepository);
  @override
  Future<DataState<BookingDetailsApiResponse>> call({void params}) {
    return _bookingsRepository.getCurrentBookings();
  }
}
