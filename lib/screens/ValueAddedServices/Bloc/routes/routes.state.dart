import 'package:equatable/equatable.dart';
import 'package:dio/dio.dart';
import '../../Models/routes.model.dart';

abstract class RoutesState extends Equatable {
  final List<RouteModel>? routeModel;
  final DioException? error;

  const RoutesState({this.routeModel, this.error});

  @override
  List<Object?> get props => [routeModel, error];
}

class RoutesLoading extends RoutesState {
  const RoutesLoading();
}

class RoutesLoaded extends RoutesState {
  const RoutesLoaded(List<RouteModel> routeModel) : super(routeModel: routeModel);
}

class RoutesError extends RoutesState {
  const RoutesError(DioException error) : super(error: error);
}
