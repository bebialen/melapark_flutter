import '../core/resources/data_state.dart';
import '../models/post/BookingStartedModel.dart';

abstract class BookingPaymentRepository{
  Future<DataState<BookingStartedModel>> bookingStarted(String? token, String? parkingid,String? vehid,String? bookingdate,String? bookingtime,String duration,String amount );
}