import '../../../core/resources/data_state.dart';
import '../Models/routeDetails.model.dart';
import '../Models/routes.model.dart';
import '../repository/valueAddedService.Repository.dart';

class ValueAddedServiceUseCase {
  final ValueAddedServiceRepository _valueAddedServiceRepository;

  ValueAddedServiceUseCase(this._valueAddedServiceRepository);

  Future<DataState<List<RouteModel>>> getRoutes() {
    return _valueAddedServiceRepository.getRoutes();
  }

  Future<DataState<RouteDetailsResponse>> getRouteDetails() {
    return _valueAddedServiceRepository.getRouteDetails();
  }
}
