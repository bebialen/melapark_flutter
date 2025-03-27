import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../../models/post/BookingConfirmModel.dart';

abstract class BookingConfirmState {
  final BookingConfirmApiResponse? bookingConfirmApiResponse;
  final DioException? error;
  const BookingConfirmState({this.bookingConfirmApiResponse, this.error});


  @override
  List<Object?> get props => [bookingConfirmApiResponse!, error];
}

class BookingConfirmLoading extends BookingConfirmState {
  const BookingConfirmLoading();
}

class BookingConfirmDone extends BookingConfirmState {
  const BookingConfirmDone(BookingConfirmApiResponse bookingConfirm)
      : super(bookingConfirmApiResponse: bookingConfirm);
}

class BookingConfirmError extends BookingConfirmState {
  const BookingConfirmError(DioException error) : super(error: error);
}

class ShowReviewDialogState extends BookingConfirmState {}

