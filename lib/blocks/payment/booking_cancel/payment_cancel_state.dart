import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../models/post/BookingCancelModel.dart';

abstract class BookingCancelState extends Equatable {
  final BookingCancelApiResponse? bookingCancelApiResponse;
  final DioException? error;
  const BookingCancelState({this.bookingCancelApiResponse, this.error});

  @override
  List<Object?> get props => [bookingCancelApiResponse!, error];
}

class BookingCancelLoading extends BookingCancelState {
  const BookingCancelLoading();
}

class BookingCancelDone extends BookingCancelState {
  const BookingCancelDone(BookingCancelApiResponse bookingCancel)
      : super(bookingCancelApiResponse: bookingCancel);
}

class BookingCancelError extends BookingCancelState {
  const BookingCancelError(DioException error) : super(error: error);
}