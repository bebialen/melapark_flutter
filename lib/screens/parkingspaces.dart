import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/blocks/connectivity/connectivity_bloc.dart';
import 'package:parkochi/blocks/connectivity/connectivity_state.dart';
import 'package:parkochi/blocks/location/location_services_event.dart';
import 'package:parkochi/blocks/location/location_services_state.dart';
import 'package:parkochi/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:parkochi/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/widgets/block_data_builder.dart';
import 'package:parkochi/widgets/screen_builder.dart';
import '../blocks/location/location_services_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../widgets/background_img_widget.dart';

class Parkingspaces extends StatelessWidget {
  final bool showMap;
  const Parkingspaces({Key? key, required this.showMap}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Locale systemLanguage = Localizations.localeOf(context);

    return Scaffold(
      body: Stack(
        children: [
          Column(children: [
            Expanded(
                flex: 1,
                child: ScreenBuilderWidget(
                  pageTitle: _buildLocationTitle(context),
                  showMap: true,
                  child: BlockDataBuilder(showMap: showMap),
                ))
          ]),
          Visibility(
              visible: showMap ? false : true,
              child: const BackgroundImageWidget()), // Now using the new widget
        ],
      ),
    );
  }

  static Widget _buildLocationTitle(BuildContext context) {
    void _showNoInternetDialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(AppLocalizations.of(context)!.conCheck),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(AppLocalizations.of(context)!.ok),
            ),
          ],
        ),
      );
    }

    //context.read<LocationServiceBloc>().add(GetLocation());
    return MultiBlocListener(
        listeners: [
          BlocListener<LocationServiceBloc, LocationServiceState>(
            listener: (context, state) {
              if (state is LocationLoaded) {
                // context.read<LocationServiceBloc>().add(GetLocation());
                context.read<RemoteParkingspacesBloc>().add(GetParkingspaces(
                    state.latitude.toString(), state.longitude.toString()));
              }
              if (state is LocationServiceDisabled) {
                context
                    .read<RemoteParkingspacesBloc>()
                    .add(GetParkingspaces("", ""));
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
