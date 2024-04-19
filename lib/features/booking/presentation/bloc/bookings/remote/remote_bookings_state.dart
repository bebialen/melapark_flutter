import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/features/booking/domain/entities/bookings.dart';

abstract class RemoteBookingsState extends Equatable {
  final List<BookingsEntity>? bookings;
  final DioException? error;
  const RemoteBookingsState({this.bookings, this.error});

  @override
  List<Object> get props => [bookings!, error!];
}

class RemoteBookingsLoading extends RemoteBookingsState {
  const RemoteBookingsLoading();
}

class RemoteBookingsDone extends RemoteBookingsState {
  const RemoteBookingsDone(List<BookingsEntity> bookings)
      : super(bookings: bookings);
}

class RemoteBookingsError extends RemoteBookingsState {
  const RemoteBookingsError(DioException error) : super(error: error);
}
