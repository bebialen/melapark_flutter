import 'package:winpark/models/post/BookingStartedModel.dart';

import '../core/resources/data_state.dart';
import '../repository/Booking_payment_repository.dart';

class BookingPaymentUseCase{
  final BookingPaymentRepository _BookingPaymentRepository;

  BookingPaymentUseCase(this._BookingPaymentRepository);

  Future<DataState<BookingStartedModel>> bookingStarted(String? token, String? parkingid, String? vehid,String? bookingdate,String? bookingtime,String duration,String amount ) {
    return _BookingPaymentRepository.bookingStarted(token,parkingid,vehid,bookingdate,bookingtime,duration,amount);
  }
}