

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routes/routes.event.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routes/routes.state.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routes.model.dart';

import '../../../../core/resources/data_state.dart';
import '../../usecases/valueAddedService.usecase.dart';


class RoutesBloc extends Bloc<RoutesEvent, RoutesState> {
  final ValueAddedServiceUseCase _useCase;

  RoutesBloc(this._useCase) : super(const RoutesLoading()) {
    on<GetRoutesEvent>(_onGetRoutes);
  }

  void _onGetRoutes(GetRoutesEvent event, Emitter<RoutesState> emit) async {
    emit(const RoutesLoading());
    final dataState = await _useCase.getRoutes();

    if (dataState is DataSuccess) {
      emit(RoutesLoaded(dataState.data!));
    } else if (dataState is DataFailed) {
      emit(RoutesError(dataState.error!));
    }
  }
}
