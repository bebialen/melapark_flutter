import 'package:parkochi/screens/ValueAddedServices/Models/routeDetails.model.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routes.model.dart';

import '../../../core/resources/data_state.dart';

abstract class ValueAddedServiceRepository {
  Future<DataState<List<RouteModel>>> getRoutes();
  Future<DataState<RouteDetailsResponse>> getRouteDetails();
}