import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/booking_detail_model.dart';

abstract class RemoteBookingsState extends Equatable {
  final BookingDetailsApiResponse? bookingDetailsApiResponse;
  final DioException? error;
  const RemoteBookingsState({this.bookingDetailsApiResponse, this.error});

  @override
  List<Object> get props => [bookingDetailsApiResponse!, error!];
}

class RemoteBookingsLoading extends RemoteBookingsState {
  const RemoteBookingsLoading();
}

class RemoteBookingsDone extends RemoteBookingsState {
  const RemoteBookingsDone(BookingDetailsApiResponse bookings)
      : super(bookingDetailsApiResponse: bookings);
}

class RemoteBookingsError extends RemoteBookingsState {
  const RemoteBookingsError(DioException error) : super(error: error);
}
