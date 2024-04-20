import 'package:winpark/models/parkingspace.dart';

import '../core/resources/data_state.dart';

abstract class ParkingspaceRepository {
  Future<DataState<List<ParkingspaceModel>>> getParkingspace();
}
