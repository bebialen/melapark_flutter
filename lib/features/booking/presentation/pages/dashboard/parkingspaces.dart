
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/features/booking/presentation/widgets/parkingspace_tile.dart';

import '../../bloc/parkingspace/remote/remote_parkingspace_bloc.dart';
import '../../bloc/parkingspace/remote/remote_parkingspace_state.dart';

class Parkingspaces extends StatelessWidget{

  const Parkingspaces({Key? key}): super(key: key);
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar: _buildAppBar(),
    body: _buildBody(),
  );
  }

  _buildAppBar(){
    return AppBar(
      title: Text(
        'Parkingspaces',
        style: TextStyle(
          color: Colors.black
        ),
      ),
    );
  }
}

_buildBody() {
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
