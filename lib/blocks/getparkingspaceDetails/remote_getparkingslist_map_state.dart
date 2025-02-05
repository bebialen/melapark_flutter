import 'package:dio/dio.dart';
import 'package:parkochi/models/getparkingslist_model.dart';

abstract class RemoteGetParkingsListMapState {
  final ParkingsListResponse? getParkingsListApiResponse;
  final DioException? error;
  const RemoteGetParkingsListMapState(
      {this.getParkingsListApiResponse, this.error});
}

class RemoteGetParkingsListMapLoading extends RemoteGetParkingsListMapState {
  const RemoteGetParkingsListMapLoading();
}

class RemoteGetParkingsListMapDone extends RemoteGetParkingsListMapState {
  const RemoteGetParkingsListMapDone(ParkingsListResponse getParkingsList)
      : super(getParkingsListApiResponse: getParkingsList);
}

class RemoteGetParkingsListMapError extends RemoteGetParkingsListMapState {
  const RemoteGetParkingsListMapError(DioException error) : super(error: error);
}
