import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/block_data_builder.dart';
import 'package:winpark/widgets/screen_builder.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../blocks/location/location_services_bloc.dart';

import '../blocks/location/location_services_event.dart';
import '../core/constants/text_constants.dart';
import '../permissions/location_permission/printCurrentLocation.dart';

class Parkingspaces extends StatelessWidget {
  const Parkingspaces({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final locationServiceBloc = BlocProvider.of<LocationServiceBloc>(context);
    locationServiceBloc.add(CheckLocationServiceEvent());

    return BlocConsumer<LocationServiceBloc, LocationServiceState>(
        listener: (context, state) => {if (state is CurrentLocationState) {}},
        builder: (BuildContext context, LocationServiceState state) {
          return Scaffold(
            // appBar: AppBarBuilder.buildAppBar(context),
            body: Column(
                // decoration:
                //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
                children: [
                  Expanded(
                      flex: 1,
                      child: ScreenBuilderWidget(
                        pageTitle: _buildLocationTitle(),
                        child: const BlockDataBuilder(),
                      ))
                ]),
          );
        });
  }

  static Widget _buildLocationTitle() {
    return BlocConsumer<LocationServiceBloc, LocationServiceState>(
      listener: (context, state) {
        if (state is LocationServiceEnabledState) {
          context
              .read<LocationServiceBloc>()
              .add(RequestCurrentLocationEvent());
        }
      },
      builder: (BuildContext context, LocationServiceState state) {
        if (state is CurrentLocationState) {
          return FutureBuilder<String>(
            future: printCurrentLocationName(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done &&
                  snapshot.hasData) {
                String locationName = snapshot.data ?? 'Parkingspaces';
                return Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 19.0),
                      child: Text(
                        locationName,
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
                return const Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 19.0),
                      child: Text(
                        noGps,
                        style: TextStyle(color: booking_white),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 5.0),
                      child: Icon(
                        Icons.location_off,
                        color: booking_white,
                      ),
                    ),
                  ],
                );
              }
            },
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
