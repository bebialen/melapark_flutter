import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/pre_book_timing.dart';

abstract class PrebookTimingState extends Equatable {
  final PrebookTimingApiResponse? prebookTimingApiResponse;
  final DioException? error;
  const PrebookTimingState({this.prebookTimingApiResponse, this.error});

  @override
  List<Object> get props => [prebookTimingApiResponse!, error!];
}

class PrebookTimingLoading extends PrebookTimingState {
  const PrebookTimingLoading();
}

class PrebookTimingDone extends PrebookTimingState {
  const PrebookTimingDone(PrebookTimingApiResponse details)
      : super(prebookTimingApiResponse: details);
}

class PrebookTimingError extends PrebookTimingState {
  const PrebookTimingError(DioException error) : super(error: error);
}
