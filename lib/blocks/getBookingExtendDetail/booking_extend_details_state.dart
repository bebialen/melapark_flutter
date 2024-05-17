import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../models/extend_book_details.dart';

abstract class ExtendBookDetailsState extends Equatable {
  final ExtendBookDetailsApiResponse? extendBookDetailsApiResponse;
  final DioException? error;
  const ExtendBookDetailsState({this.extendBookDetailsApiResponse, this.error});

  @override
  List<Object> get props => [];
}

class ExtendBookDetailsLoading extends ExtendBookDetailsState {
  const ExtendBookDetailsLoading();
}

class ExtendBookDetailsDone extends ExtendBookDetailsState {
  const ExtendBookDetailsDone(ExtendBookDetailsApiResponse details)
      : super(extendBookDetailsApiResponse: details);
}

class ExtendBookDetailsError extends ExtendBookDetailsState {
  const ExtendBookDetailsError(DioException error) : super(error: error);
}