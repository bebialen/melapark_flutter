import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:parkochi/models/booking_detail_model.dart';
import 'package:parkochi/models/getparkingslist_model.dart';

abstract class RemoteGetParkingsListState extends Equatable {
  final ParkingsListResponse? getParkingsListApiResponse;
  final DioException? error;
  const RemoteGetParkingsListState({this.getParkingsListApiResponse, this.error});

  @override
  List<Object?> get props => [getParkingsListApiResponse!, error];
}

class RemoteGetParkingsListLoading extends RemoteGetParkingsListState {
  const RemoteGetParkingsListLoading();
}

class RemoteGetParkingsListDone extends RemoteGetParkingsListState {
  const RemoteGetParkingsListDone(ParkingsListResponse getParkingsList)
      : super(getParkingsListApiResponse: getParkingsList);
}

class RemoteGetParkingsListError extends RemoteGetParkingsListState {
  const RemoteGetParkingsListError(DioException error) : super(error: error);
}
