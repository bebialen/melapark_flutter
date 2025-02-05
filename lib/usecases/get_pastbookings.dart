import 'package:parkochi/core/resources/data_state.dart';
import 'package:parkochi/core/usecases/usecase.dart';

import '../models/pastbooking_model.dart';
import '../repository/pastbooking_repository.dart';

class GetPastBookingsUseCase
    implements UseCase<DataState<PastBookingDetailsApiResponse>, void> {
  final PastBookingsRepository _pastbookingsRepository;

  GetPastBookingsUseCase(this._pastbookingsRepository);
  @override
  Future<DataState<PastBookingDetailsApiResponse>> call({void params}) {
    return _pastbookingsRepository.getPastBookings();
  }
}
