import 'package:parkochi/models/extend_book_details.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../repository/booking_extend_repository.dart';

class GetExtendbookDetailsUseCase {
  final BookingExtendRepository _bookingExtendRepository;

  GetExtendbookDetailsUseCase(this._bookingExtendRepository);
  @override
  Future<DataState<ExtendBookDetailsApiResponse>> extendBookings(
      String? bookingid) {
    return _bookingExtendRepository.extendBookings(bookingid!);
  }

}