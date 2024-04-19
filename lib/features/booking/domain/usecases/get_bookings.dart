import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/features/booking/domain/entities/bookings.dart';
import 'package:winpark/features/booking/domain/repository/bookings_repository.dart';

class GetBookingsUseCase implements UseCase<DataState<List<BookingsEntity>>, void>{
  final BookingsRepository _bookingsRepository;

  GetBookingsUseCase(this._bookingsRepository);
  @override
  Future<DataState<List<BookingsEntity>>> call({void params}) {
    return _bookingsRepository.getCurrentBookings();
  }
  
}