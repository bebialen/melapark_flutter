import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/core/resources/data_state.dart';
import 'package:winpark/features/booking/domain/usecases/get_parkingspace.dart';
import 'package:winpark/features/booking/presentation/bloc/parkingspace/remote/remote_parkingspace_event.dart';
import 'package:winpark/features/booking/presentation/bloc/parkingspace/remote/remote_parkingspace_state.dart';

class RemoteParkingspacesBloc extends Bloc<RemoteParkingspacesEvent,RemoteParkingspaceState>{

  final GetParkingspaceUseCase _getParkingspaceUseCase;
  RemoteParkingspacesBloc(this._getParkingspaceUseCase) : super(const RemoteParkingspaceLoading()){
    on<GetParkingspaces>(onGetParkingspaces);
  }

  void onGetParkingspaces(GetParkingspaces event,Emitter<RemoteParkingspaceState>emit)async{
    final dataState = await _getParkingspaceUseCase();
    if(dataState is DataSuccess && dataState.data!.isNotEmpty){
      emit(
        RemoteParkingspaceDone(dataState.data!)
      );
    }
    if(dataState is DataFailed){
      print(dataState.error!.message);
      emit(
        RemoteParkingspaceError(dataState.error!)
      );
    }
  }
}