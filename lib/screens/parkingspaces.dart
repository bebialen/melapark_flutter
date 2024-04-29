import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/widgets/block_data_builder.dart';
import 'package:winpark/widgets/screen_builder.dart';
import '../blocks/location/location_services_bloc.dart';

import '../blocks/location/location_services_event.dart';

class Parkingspaces extends StatelessWidget {
  const Parkingspaces({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final locationServiceBloc = BlocProvider.of<LocationServiceBloc>(context);
    locationServiceBloc.add(CheckLocationServiceEvent());
    locationServiceBloc.add(RequestCurrentLocationEvent());

    return const Scaffold(
      // appBar: AppBarBuilder.buildAppBar(context),
      body: Column(
          // decoration:
          //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
          children: [
            Expanded(
                flex: 1,
                child: ScreenBuilderWidget(
                  // child: Placeholder(),
                  child: BlockDataBuilder(),
                ))
          ]),
    );
  }
}
