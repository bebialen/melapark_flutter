import '../../../../core/resources/data_state.dart';
import '../entities/parkingspace.dart';

abstract class ParkingspaceRepository{
Future<DataState<List<ParkingspaceEntity>>> getParkingspace();
}