import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/config/theme/app_themes.dart';
import 'package:winpark/features/booking/presentation/bloc/parkingspace/remote/remote_parkingspace_bloc.dart';

import 'package:winpark/injection_container.dart';

import 'features/booking/presentation/bloc/parkingspace/remote/remote_parkingspace_event.dart';
import 'features/booking/presentation/pages/dashboard/parkingspaces.dart';

Future<void> main() async {
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemoteParkingspacesBloc>(
        create: (context) => sl()..add(const GetParkingspaces()),
        child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: theme(),
            home: const Parkingspaces()));
  }
}
