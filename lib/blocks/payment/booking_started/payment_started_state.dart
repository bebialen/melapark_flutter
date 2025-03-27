import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../models/post/BookingStartedModel.dart';

abstract class BookingStartedState extends Equatable {
  final BookingStartedApiResponse? bookingStartedApiResponse;
  final DioException? error;
  const BookingStartedState({this.bookingStartedApiResponse, this.error});

  @override
  List<Object?> get props => [bookingStartedApiResponse, error];
}

class BookingStartedLoading extends BookingStartedState {
  const BookingStartedLoading();
}

class BookingStartedDone extends BookingStartedState {
  BookingStartedDone(BookingStartedApiResponse bookingsStarted)
      : super(bookingStartedApiResponse: bookingsStarted);
}

// class ShowReviewDialogState extends BookingStartedState {}

class BookingStartedError extends BookingStartedState {
  const BookingStartedError(DioException error) : super(error: error);
}
