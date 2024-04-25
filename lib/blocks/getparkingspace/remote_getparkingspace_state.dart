import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/getparkingspaces_model.dart';

abstract class RemoteGetParkingSpacesState extends Equatable {
  final ParkingSpacesResponse? getParkingSpacesApiResponse;
  final DioException? error;
  const RemoteGetParkingSpacesState({this.getParkingSpacesApiResponse, this.error});

  @override
  List<Object> get props => [getParkingSpacesApiResponse!, error!];
}

class RemoteGetParkingSpacesLoading extends RemoteGetParkingSpacesState {
  const RemoteGetParkingSpacesLoading();
}

class RemoteGetParkingSpacesDone extends RemoteGetParkingSpacesState {
  const RemoteGetParkingSpacesDone(ParkingSpacesResponse getParkingSpaces)
      : super(getParkingSpacesApiResponse: getParkingSpaces);
}

class RemoteGetParkingSpacesError extends RemoteGetParkingSpacesState {
  const RemoteGetParkingSpacesError(DioException error) : super(error: error);
}
