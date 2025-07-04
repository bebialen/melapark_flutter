




import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import '../../Models/routeDetails.model.dart';

abstract class RouteDetailsState extends Equatable {
  final RouteDetailsResponse? routeDetails;
  final DioException? error;

  const RouteDetailsState({this.routeDetails, this.error});

  @override
  List<Object?> get props => [routeDetails, error];
}

class RouteDetailsLoading extends RouteDetailsState {
  const RouteDetailsLoading();
}

class RouteDetailsLoaded extends RouteDetailsState {
  const RouteDetailsLoaded(RouteDetailsResponse details)
      : super(routeDetails: details);
}

class RouteDetailsError extends RouteDetailsState {
  const RouteDetailsError(DioException error) : super(error: error);
}
