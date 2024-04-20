import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/bookings.dart';
import 'package:winpark/repository/bookings_repository.dart';

class GetBookingsUseCase
    implements UseCase<DataState<List<BookingsModel>>, void> {
  final BookingsRepository _bookingsRepository;

  GetBookingsUseCase(this._bookingsRepository);
  @override
  Future<DataState<List<BookingsModel>>> call({void params}) {
    return _bookingsRepository.getCurrentBookings();
  }
}
