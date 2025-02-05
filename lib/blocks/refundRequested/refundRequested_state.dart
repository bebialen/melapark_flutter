import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/post/RefundRequestedModel.dart';

abstract class RefundRequestedState extends Equatable {
  final RefundRequestedApiResponse? refundRequestedApiResponse;
  final DioException? error;
  const RefundRequestedState({this.refundRequestedApiResponse, this.error});

  @override
  List<Object?> get props => [refundRequestedApiResponse, error];
}

class RefundRequestedLoading extends RefundRequestedState {
  const RefundRequestedLoading();
}

class RefundRequestedDone extends RefundRequestedState {
  RefundRequestedDone(RefundRequestedApiResponse refundRequested)
      : super(refundRequestedApiResponse: refundRequested);
}

class RefundRequestedError extends RefundRequestedState {
  const RefundRequestedError(DioException error) : super(error: error);
}