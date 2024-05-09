import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../models/mybooking_detail_model.dart';

abstract class MyBookingDetailState extends Equatable {
  final MyBookingDetailApiResponse? getMyBookingDetailApiResponse;
  final DioException? error;
  const MyBookingDetailState({this.getMyBookingDetailApiResponse, this.error});

  @override
  List<Object> get props => [getMyBookingDetailApiResponse!, error!];
}

class MyBookingDetailLoading extends MyBookingDetailState {
  const MyBookingDetailLoading();
}

class MyBookingDetailDone extends MyBookingDetailState {
  const MyBookingDetailDone(
      MyBookingDetailApiResponse getMyBookingDetailApiResponse)
      : super(getMyBookingDetailApiResponse: getMyBookingDetailApiResponse);
}

class MyBookingDetailError extends MyBookingDetailState {
  const MyBookingDetailError(DioException error) : super(error: error);
}
