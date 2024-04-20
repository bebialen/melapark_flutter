import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_state.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/widgets/screen_widgets/screen_parkingspace_tile.dart';

class BlockDataBuilder extends StatelessWidget {
  const BlockDataBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
      builder: (_, state) {
        if (state is RemoteParkingspaceLoading) {
          return const Center(child: CupertinoActivityIndicator());
        }
        if (state is RemoteParkingspaceError) {
          return const Center(child: Icon(Icons.refresh));
        }
        if (state is RemoteParkingspaceDone) {
          return ParkingSpaceList(
              organizations: state.parkingspaces?.organizations);
        }
        return const SizedBox();
      },
    );
  }
}

class ParkingSpaceList extends StatelessWidget {
  final List<Organization>? organizations;
  const ParkingSpaceList({super.key, this.organizations});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        return ParkingspaceWidget(
          parkingspace: organizations?[index],
        );
      },
      itemCount: organizations?.length,
    );
  }
}
