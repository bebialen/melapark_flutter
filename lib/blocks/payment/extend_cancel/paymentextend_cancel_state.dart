import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../models/post/BookingExtendCancel.dart';

abstract class BookingExtendCancelState extends Equatable {
  final BookingExtendCancelApiResponse? bookingExtendCancelApiResponse;
  final DioException? error;
  const BookingExtendCancelState({this.bookingExtendCancelApiResponse, this.error});

  @override
  List<Object?> get props => [bookingExtendCancelApiResponse!, error];
}

class BookingExtendCancelLoading extends BookingExtendCancelState {
  const BookingExtendCancelLoading();
}

class BookingExtendCancelDone extends BookingExtendCancelState {
  const BookingExtendCancelDone(BookingExtendCancelApiResponse bookingCancel)
      : super(bookingExtendCancelApiResponse: bookingCancel);
}

class BookingExtendCancelError extends BookingExtendCancelState {
  const BookingExtendCancelError(DioException error) : super(error: error);
}