import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';
import 'package:parkochi/models/pre_book_timing.dart';
import 'package:parkochi/repository/bookings_repository.dart';

class GetPrebookTimingUseCase
    implements UseCase<DataState<PrebookTimingApiResponse>, void> {
  final BookingsRepository _bookingsRepository;

  GetPrebookTimingUseCase(this._bookingsRepository);
  @override
  Future<DataState<PrebookTimingApiResponse>> call({void params}) {
    return _bookingsRepository.getPrebookTiming();
  }
}
