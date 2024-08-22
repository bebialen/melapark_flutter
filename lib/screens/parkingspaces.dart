import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/connectivity/connectivity_bloc.dart';
import 'package:winpark/blocks/connectivity/connectivity_state.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/block_data_builder.dart';
import 'package:winpark/widgets/screen_builder.dart';
import '../blocks/location/location_services_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Parkingspaces extends StatelessWidget {
  final bool showMap;
  const Parkingspaces({Key? key, required this.showMap}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Locale systemLanguage = Localizations.localeOf(context);
    print(systemLanguage);
    print('''
===============================================================
                     SYSTEM LANGUAGE DETECTED  2nd TIME
===============================================================
                 System Language: ${systemLanguage}
===============================================================
''');


    return Scaffold(
      body: Column(children: [
        Expanded(
            flex: 1,
            child: ScreenBuilderWidget(
              pageTitle: _buildLocationTitle(context),
              showMap: true,
              child:  BlockDataBuilder(showMap: showMap),

            ))
      ]),
    );
  }

  static Widget _buildLocationTitle(BuildContext context) {
    void _showNoInternetDialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content:  Text(AppLocalizations.of(context)!.
          conCheck),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child:  Text(AppLocalizations.of(context)!.
              ok),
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
