import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/features/widgets/screen_widgets/screen_parkingspace_tile.dart';

import '../../booking/presentation/bloc/parkingspace/remote/remote_parkingspace_bloc.dart';
import '../../booking/presentation/bloc/parkingspace/remote/remote_parkingspace_state.dart';

import 'package:permission_handler/permission_handler.dart';
class ScreenBlocBuilder{

  static Widget buildBody() {
    return BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(

      builder: (_, state) {

        if (state is RemoteParkingspaceLoading) {
          return const Center(child: CupertinoActivityIndicator());
        }
        if (state is RemoteParkingspaceError) {
          return const Center(child: Icon(Icons.refresh));
        }
        if (state is RemoteParkingspaceDone) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return ParkingspaceWidget(
                parkingspace: state.parkingspaces![index],
              );
            },
            itemCount: state.parkingspaces!.length,
          );
        }


        return const SizedBox();
      },);
  }
}