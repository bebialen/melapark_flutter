import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:winpark/models/booking_model.dart';

abstract class RemoteParkingspaceState extends Equatable {
  final BookingApiResponse? parkingspaces;
  final DioException? error;

  const RemoteParkingspaceState({this.parkingspaces, this.error});

  @override
  List<Object?> get props => [parkingspaces!, error];
}

class RemoteParkingspaceLoading extends RemoteParkingspaceState {
  const RemoteParkingspaceLoading();
}

class RemoteParkingspaceDone extends RemoteParkingspaceState {
  const RemoteParkingspaceDone(BookingApiResponse parkingspace)
      : super(parkingspaces: parkingspace);
}

class RemoteParkingspaceError extends RemoteParkingspaceState {
  const RemoteParkingspaceError(DioException error) : super(error: error);
}
