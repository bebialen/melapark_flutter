import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/connectivity/connectivity_bloc.dart';
import 'package:winpark/blocks/connectivity/connectivity_state.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/block_data_builder.dart';
import 'package:winpark/widgets/screen_builder.dart';
import '../blocks/location/location_services_bloc.dart';

class Parkingspaces extends StatelessWidget {
  const Parkingspaces({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Expanded(
            flex: 1,
            child: ScreenBuilderWidget(
              pageTitle: _buildLocationTitle(context),
              child: const BlockDataBuilder(),
            ))
      ]),
    );
  }

  static Widget _buildLocationTitle(BuildContext context) {
    void _showNoInternetDialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('No Internet Connection'),
          content: const Text('Please check your internet connection.'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }

    context.read<LocationServiceBloc>().add(GetLocation());
    return MultiBlocListener(
        listeners: [
          BlocListener<LocationServiceBloc, LocationServiceState>(
            listener: (context, state) {
              if (state is LocationLoaded) {
                context.read<RemoteParkingspacesBloc>().add(GetParkingspaces(
                    state.latitude.toString(), state.longitude.toString()));
              }
            },
          ),
          BlocListener<ConnectivityBloc, ConnectivityState>(
            listener: (context, state) {
              print(state);
              if (state is ConnectivityFailure) {
                _showNoInternetDialog(context);
              }
            },
          ),
        ],
        child: BlocBuilder<LocationServiceBloc, LocationServiceState>(
          builder: (context, state) {
            if (state is LocationLoaded) {
              return Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 19.0),
                    child: Text(
                      state.locationName ?? "",
                      style: const TextStyle(color: booking_white),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 5.0),
                    child: Icon(
                      Icons.location_on,
                      color: booking_white,
                    ),
                  ),
                ],
              );
            } else {
              return const SizedBox();
            }
          },
        ));
  }
}
