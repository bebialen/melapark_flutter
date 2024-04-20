import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/config/theme/app_themes.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
import 'package:winpark/injection_container.dart';
import 'package:winpark/config/route/route_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,]);
  runApp(
      MultiBlocProvider(
         providers: [
           BlocProvider(
             create: (context) => AuthenticationBloc(),
           ),
         ],
         child: const MyApp(),
      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: routerConfig,
      title: "Win Park",
      theme: AppTheme.theme(),
    );
  }
}
