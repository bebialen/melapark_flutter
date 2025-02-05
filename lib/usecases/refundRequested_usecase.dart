import 'package:parkochi/models/post/RefundRequestedModel.dart';
import 'package:parkochi/repository/refundRequested_repository.dart';

import '../core/resources/data_state.dart';
import '../models/post/BookingStartedModel.dart';

class RefundRequestedUseCase {
  final RefundRequestedRepository _RefundRequestedRepository;

  RefundRequestedUseCase(this._RefundRequestedRepository);

  Future<DataState<RefundRequestedApiResponse>> refundRequested(
      String? bookingid,
      String? payid,
      String? amount,
      String? charges,
      String canceltime) {
    return _RefundRequestedRepository.refundRequested(
        bookingid, payid, amount, charges, canceltime);
  }
}