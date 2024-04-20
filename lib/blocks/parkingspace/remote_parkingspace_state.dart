import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/parkingspace.dart';

abstract class RemoteParkingspaceState extends Equatable {
  final List<ParkingspaceModel>? parkingspaces;
  final DioError? error;

  const RemoteParkingspaceState({this.parkingspaces, this.error});

  List<Object> get props => [parkingspaces!, error!];
}

class RemoteParkingspaceLoading extends RemoteParkingspaceState {
  const RemoteParkingspaceLoading();
}

class RemoteParkingspaceDone extends RemoteParkingspaceState {
  const RemoteParkingspaceDone(List<ParkingspaceModel> parkingspace)
      : super(parkingspaces: parkingspace);
}

class RemoteParkingspaceError extends RemoteParkingspaceState {
  const RemoteParkingspaceError(DioError error) : super(error: error);
}
