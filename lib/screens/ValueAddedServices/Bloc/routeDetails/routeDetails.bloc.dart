

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routeDetails/routeDetails.event.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routeDetails/routeDetails.state.dart';

import '../../../../core/resources/data_state.dart';
import '../../usecases/valueAddedService.usecase.dart';


class RouteDetailsBloc extends Bloc<RouteDetailsEvent, RouteDetailsState> {
  final ValueAddedServiceUseCase _useCase;

  RouteDetailsBloc(this._useCase) : super(const RouteDetailsLoading()) {
    on<GetRouteDetailsEvent>(_onGetRouteDetails);
  }

  void _onGetRouteDetails(GetRouteDetailsEvent event, Emitter<RouteDetailsState> emit) async {
    emit(const RouteDetailsLoading());
    final dataState = await _useCase.getRouteDetails();

    if (dataState is DataSuccess) {
      emit(RouteDetailsLoaded(dataState.data!));
    } else if (dataState is DataFailed) {
      emit(RouteDetailsError(dataState.error!));
    }
  }
}
