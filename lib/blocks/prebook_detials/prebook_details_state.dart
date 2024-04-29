import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/pre_book_details.dart';

abstract class PrebookDetailsState extends Equatable {
  final PreBookDetailsApiResponse? preBookDetailsApiResponse;
  final DioException? error;
  const PrebookDetailsState({this.preBookDetailsApiResponse, this.error});

  @override
  List<Object> get props => [preBookDetailsApiResponse!, error!];
}

class PrebookDetailsLoading extends PrebookDetailsState {
  const PrebookDetailsLoading();
}

class PrebookDetailsDone extends PrebookDetailsState {
  const PrebookDetailsDone(PreBookDetailsApiResponse details)
      : super(preBookDetailsApiResponse: details);
}

class PrebookDetailsError extends PrebookDetailsState {
  const PrebookDetailsError(DioException error) : super(error: error);
}
