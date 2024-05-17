import 'package:dio/dio.dart';

import '../../../models/post/BookingExtendConfirm.dart';

abstract class BookingExtendConfirmState {
  final BookingExtendConfirmApiResponse? bookingExtendConfirmApiResponse;
  final DioException? error;
  const BookingExtendConfirmState({this.bookingExtendConfirmApiResponse, this.error});


  @override
  List<Object?> get props => [bookingExtendConfirmApiResponse!, error];
}

class BookingExtendConfirmLoading extends BookingExtendConfirmState {
  const BookingExtendConfirmLoading();
}

class BookingExtendConfirmDone extends BookingExtendConfirmState {
  const BookingExtendConfirmDone(BookingExtendConfirmApiResponse bookingExtendConfirm)
      : super(bookingExtendConfirmApiResponse: bookingExtendConfirm);
}

class BookingExtendConfirmError extends BookingExtendConfirmState {
  const BookingExtendConfirmError(DioException error) : super(error: error);
}