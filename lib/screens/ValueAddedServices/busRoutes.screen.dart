import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/screens/ValueAddedServices/Models/routes.model.dart';
import 'package:shimmer/shimmer.dart';
import 'Bloc/routes/routes.bloc.dart';
import 'Bloc/routes/routes.event.dart';
import 'Bloc/routes/routes.state.dart';
import 'BusTrips.screen.dart'; // Adjust as needed

class BusRoutePage extends StatefulWidget {
  const BusRoutePage({super.key});

  @override
  State<BusRoutePage> createState() => _BusRoutePageState();
}

class _BusRoutePageState extends State<BusRoutePage> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // Start shimmer then dispatch Bloc event
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => isLoading = false);
    });

    // Trigger the Bloc to fetch routes
    context.read<RoutesBloc>().add(GetRoutesEvent());
  }

  // void _toggleShimmer() {
  //   setState(() => isLoading = !isLoading);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bus Routes',style: TextStyle(fontFamily: 'Montserrat'),),
        leading: Platform.isIOS
            ? CupertinoNavigationBarBackButton(
                // iOS-specific back button
                color:
                    Theme.of(context).splashColor, // Same splashColor for both
                onPressed: () {
                  GoRouter.of(context)
                      .go('/parkingsLists'); // Pop the current route on iOS
                },
              )
            : IconButton(
                // Android or other platforms
                icon: const Icon(Icons.arrow_back),
                color:
                    Theme.of(context).splashColor, // Same splashColor for both
                onPressed: () {
                  Navigator.pop(context); // Pop the current route on Android
                },
              ),

        surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
        // foregroundColor: Theme.of(context as BuildContext).appBarTheme.backgroundColor,
        // foregroundColor: Colors.pink,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,

        // foregroundColor:Theme.of(context as BuildContext).scaffoldBackgroundColor ,

        centerTitle: false,
        titleTextStyle: TextStyle(

          color: Theme.of(context).appBarTheme.titleTextStyle?.color,
          fontSize: 20,
          fontFamily: "Montserrat",
        ),
        actions: [],
      ),
      body: BlocBuilder<RoutesBloc, RoutesState>(
        builder: (context, state) {
          if (state is RoutesLoading || isLoading) {
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 15, 12, 0),
              itemCount: 3,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (_, __) => _buildShimmerCard(context),
            );
          } else if (state is RoutesLoaded) {
            final routes = state.routeModel!;

            if (routes.isEmpty) {
              return const Center(child: Text('No routes available.',style: TextStyle(fontFamily: 'Montserrat'),));
            }

            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 15, 12, 0),
              itemCount: routes.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (_, i) => _buildDataCard(context, routes[i]),
            );
          } else if (state is RoutesError) {
            print("Error ${state.error}");
            return Center(
              child: Text('Failed to load routes',
              style: TextStyle(fontFamily: 'Montserrat'),),
            );
          } else {
            return const Center(child: Text('Unexpected state',
            style: TextStyle(fontFamily: 'Montserrat'),));
          }
        },
      ),
    );
  }

  Widget _buildShimmerCard(BuildContext context) {
    final cardWidth = MediaQuery.of(context).size.width - 24;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                width: cardWidth * 0.5,
                height: 15,
                decoration: BoxDecoration(
                    color: Colors.grey, borderRadius: BorderRadius.circular(8)),
              ),
              Container(
                width: cardWidth * 0.25,
                height: 15,
                decoration: BoxDecoration(
                    color: Colors.grey, borderRadius: BorderRadius.circular(8)),
              ),
            ]),
            const SizedBox(height: 25),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                width: cardWidth * 0.5,
                height: 18,
                decoration: BoxDecoration(
                    color: Colors.grey, borderRadius: BorderRadius.circular(8)),
              ),
              Container(
                width: cardWidth * 0.15,
                height: 15,
                decoration: BoxDecoration(
                    color: Colors.grey, borderRadius: BorderRadius.circular(8)),
              ),
            ]),
            const SizedBox(height: 25),
            Container(
              width: cardWidth * 0.6,
              height: 18,
              decoration: BoxDecoration(
                  color: Colors.grey, borderRadius: BorderRadius.circular(8)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataCard(BuildContext context, RouteModel r) {
    final String routeLongName = r.routeLongName;

// Trim whitespaces and split by ⇔
    final parts = routeLongName.split('-').map((s) => s.trim()).toList();

    final origin = parts.length > 0 ? parts[0] : '';
    final destination = parts.length > 1 ? parts[1] : '';

    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const RouteTimelinePage()),
      ),
      child: Card(
        color: Theme.of(context).cardTheme.color,
        surfaceTintColor: Theme.of(context).cardTheme.color,
        margin: EdgeInsets.zero,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          // side: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Network + time
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      origin,
                      maxLines: 2,
                      style: TextStyle(
                        color: Theme.of(context).primaryColorDark,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                          fontFamily: 'Montserrat'
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(CupertinoIcons.clock_fill,
                          size: 16, color: Theme.of(context).primaryColorDark),
                      const SizedBox(width: 4),
                      Text(r.arrivalTime!,
                          style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Theme.of(context).primaryColorDark)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Stop name + line number
              Row(
                children: [
                  Expanded(
                    child: Text(
                      r.routeShortName,
                      maxLines: 2,
                      style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 22, fontWeight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    // r.lineNumber,
                    r.routeId!,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Icon + destination
              Row(
                children: [
                  Container(
                    width: 30, // Set your desired size
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).primaryColorDark, // Border color
                        width: 1.0, // Border width
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.swap_horiz,
                        size: 20,
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      // r.destination,
                      // r.routeLongName,
                      destination,
                      maxLines: 1,

                      style: TextStyle(
                          fontSize: 15,
                          fontFamily: 'Montserrat',
                          color: Theme.of(context).primaryColorDark),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
