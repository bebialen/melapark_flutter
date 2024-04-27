import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/core/usecases/usecase.dart';
import 'package:winpark/models/pre_book_details.dart';
import 'package:winpark/repository/bookings_repository.dart';

class GetPrebookDetailsUseCase
    implements UseCase<DataState<PreBookDetailsApiResponse>, void> {
  final BookingsRepository _bookingsRepository;

  GetPrebookDetailsUseCase(this._bookingsRepository);
  @override
  Future<DataState<PreBookDetailsApiResponse>> call({void params}) {
    return _bookingsRepository.getPreBookDeatils();
  }
}
