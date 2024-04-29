import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

import '../../models/pastbooking_model.dart';

abstract class RemotePastBookingsState extends Equatable {
  final PastBookingDetailsApiResponse? pastbookingDetailsApiResponse;
  final DioException? error;
  const RemotePastBookingsState({this.pastbookingDetailsApiResponse, this.error});

  @override
  List<Object> get props => [pastbookingDetailsApiResponse!, error!];
}

class RemotePastBookingsLoading extends RemotePastBookingsState {
  const RemotePastBookingsLoading();
}

class RemotePastBookingsDone extends RemotePastBookingsState {
  const RemotePastBookingsDone(PastBookingDetailsApiResponse bookings)
      : super(pastbookingDetailsApiResponse: bookings);
}

class RemotePastBookingsError extends RemotePastBookingsState {
  const RemotePastBookingsError(DioException error) : super(error: error);
}
