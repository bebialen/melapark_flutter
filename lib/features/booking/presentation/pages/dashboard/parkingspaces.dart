import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/features/widgets/screen_widgets/ScreenBlocBuilder.dart';
import 'package:winpark/permissions/location_permission/request_location_permission.dart';

import '../../../../widgets/appbar_widgets/AppBarBuilder.dart';
import '../../bloc/parkingspace/remote/remote_parkingspace_bloc.dart';
import '../../bloc/parkingspace/remote/remote_parkingspace_state.dart';

class Parkingspaces extends StatelessWidget {
  const Parkingspaces({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    requestLocationPermission(context);
    return Scaffold(
      // appBar: AppBarBuilder.buildAppBar(context),
      body: Column(
          // decoration:
          //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
          children: [Expanded(flex: 1, child: ScreenBlocBuilderWidget())]),
    );
  }
}
