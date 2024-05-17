import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../models/post/BookingExtendStarted.dart';

abstract class BookingExtendStartedState extends Equatable {
  final BookingExtendStartedApiResponse? bookingExtendStartedApiResponse;
  final DioException? error;
  const BookingExtendStartedState({this.bookingExtendStartedApiResponse, this.error});

  @override
  List<Object?> get props => [bookingExtendStartedApiResponse, error];
}

class BookingExtendStartedLoading extends BookingExtendStartedState {
  const BookingExtendStartedLoading();
}

class BookingExtendStartedDone extends BookingExtendStartedState {
  BookingExtendStartedDone(BookingExtendStartedApiResponse bookingsExtendStarted)
      : super(bookingExtendStartedApiResponse: bookingsExtendStarted);
}

class BookingExtendStartedError extends BookingExtendStartedState {
  const BookingExtendStartedError(DioException error) : super(error: error);
}
