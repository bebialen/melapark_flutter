import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:winpark/features/widgets/appbar_widgets/AppBarBuilder.dart';
import 'package:winpark/features/widgets/screen_widgets/screen_parkingspace_tile.dart';
import '../../booking/presentation/bloc/parkingspace/remote/remote_parkingspace_bloc.dart';
import '../../booking/presentation/bloc/parkingspace/remote/remote_parkingspace_state.dart';

class ScreenBlocBuilderWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;
    return Expanded(
        child: Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topLeft,
      children: [
        Expanded(
          child: SizedBox(
              height: appBarHeight, child: AppBarBuilder.buildAppBar(context)),
        ),
        Positioned.fill(
          top: appBarHeight - 16,
          child: Container(
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(16))),
            child:
                BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
              builder: (_, state) {
                if (state is RemoteParkingspaceLoading) {
                  return const Center(child: CupertinoActivityIndicator());
                }
                if (state is RemoteParkingspaceError) {
                  return const Center(child: Icon(Icons.refresh));
                }
                if (state is RemoteParkingspaceDone) {
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return ParkingspaceWidget(
                        parkingspace: state.parkingspaces![index],
                      );
                    },
                    itemCount: state.parkingspaces!.length,
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        )
      ],
    ));
  }
}
