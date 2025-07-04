import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routeDetails/routeDetails.event.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routeDetails/routeDetails.state.dart';
import 'package:shimmer/shimmer.dart';
import 'package:timelines_plus/timelines_plus.dart';
import 'Bloc/routeDetails/routeDetails.bloc.dart';



class RouteTimelinePage extends StatefulWidget {
  const RouteTimelinePage({super.key});

  @override
  State<RouteTimelinePage> createState() => _RouteTimelinePageState();
}

class _RouteTimelinePageState extends State<RouteTimelinePage> {
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => isLoading = false);
    // });

    context.read<RouteDetailsBloc>().add(GetRouteDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

        appBar: AppBar(
          title: const Text('Bus Routes',style: TextStyle(fontFamily: "Montserrat"),),
          leading: Platform.isIOS
              ? CupertinoNavigationBarBackButton(  // iOS-specific back button
            color: Theme.of(context).splashColor,  // Same splashColor for both
            onPressed: () {
              GoRouter.of(context).go('/parkingsLists');  // Pop the current route on iOS
            },
          )
              : IconButton(  // Android or other platforms
            icon: const Icon(Icons.arrow_back),
            color: Theme.of(context).splashColor,  // Same splashColor for both
            onPressed: () {
              Navigator.pop(context);  // Pop the current route on Android
            },
          ),

          surfaceTintColor:Theme.of(context).scaffoldBackgroundColor ,
          // foregroundColor: Theme.of(context as BuildContext).appBarTheme.backgroundColor,
          // foregroundColor: Colors.pink,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,

          // foregroundColor:Theme.of(context as BuildContext).scaffoldBackgroundColor ,

          centerTitle: false,
          titleTextStyle: TextStyle(color: Theme.of(context).appBarTheme.titleTextStyle?.color,fontSize:20,
            fontFamily: "Montserrat-Regular",
          ),
          actions: [

          ],
        ),
      body: BlocBuilder<RouteDetailsBloc, RouteDetailsState>(
        builder: (context, state) {
          if (state is RouteDetailsLoading) {
            // print("loading...");

            return const Center(child: CircularProgressIndicator());

          } else if (state is RouteDetailsLoaded) {

            // print("loaded......");
            // ShimmerBox(height: 10, width: 20,);
            final routeDetails = state.routeDetails;

            return Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  isLoading
                      ? ShimmerBox(height: 20, width: 180)
                      :  Text(
                    'Route Overview',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Montserrat',
                      color: Theme.of(context)
                          .primaryColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  isLoading
                      ? Column(
                    children: List.generate(
                      2,
                          (index) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: ShimmerBox(height: 50, width: double.infinity),
                      ),
                    ),
                  )
                      : Column(
                    children:  [
                      _OverviewCard(
                        icon: Icons.directions_bus,
                        iconColor: Theme.of(context).primaryColorDark,
                        title: "Aluva",
                        subtitle: routeDetails!.routeId.toString(),
                      ),
                      SizedBox(height: 12),
                      // _OverviewCard(
                      //   icon: Icons.access_time,
                      //   iconColor: Colors.green,
                      //   title: 'Current Status',
                      //   subtitle: 'Arriving in 5 min',
                      // ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  isLoading
                      ? ShimmerBox(height: 20, width: 120)
                      :  Text(
                    ' Route Stops',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Montserrat',
                      color: Theme.of(context).primaryColor,

                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: SingleChildScrollView(
                      child: FixedTimeline.tileBuilder(
                        theme: TimelineThemeData(nodePosition: 0.3),
                        builder: TimelineTileBuilder.connected(
                          connectionDirection: ConnectionDirection.before,
                          itemCount: routeDetails!.trips[0].stops.length,
                          oppositeContentsBuilder: (_, index) => SizedBox(
                            height: 80,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: isLoading
                                  ? ShimmerBox(height: 14, width: 60)
                                  : Text(
                                routeDetails
                                    .trips[0]
                                    .stops[index]
                                    .arrivalTime,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Theme.of(context).primaryColor,
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.w100,
                                ),
                              ),
                            ),
                          ),
                          indicatorBuilder: (_, __) => DotIndicator(
                              color: Theme.of(context).primaryColorDark, size: 16),
                          connectorBuilder: (_, index, type) =>
                           SolidLineConnector(
                              thickness: 1,
                              color: Theme.of(context).splashColor, space: 50


                           ),
                          contentsBuilder: (_, index) => SizedBox(
                            height: 80,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: isLoading
                                  ? ShimmerBox(height: 16, width: 100)
                                  : Text(
                                routeDetails
                                    .trips[0]
                                    .stops[index]
                                    .stopName.toString(),
                                style:  TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Montserrat',
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is RouteDetailsError) {
            print("error ${state.error}");
            return Center(child: Text("Failed to load route details",style: TextStyle(fontFamily: "Montserrat"),));
          }

          // This fallback prevents "body might complete normally" warnings
          return const SizedBox.shrink();
        },
      )


    );
  }

}

class _OverviewCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title, subtitle;

  const _OverviewCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Theme.of(context).cardTheme.color,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),

      width: double.infinity,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF9EEE10),
              borderRadius: BorderRadius.circular(6),
            ),
            padding:  EdgeInsets.all(8),
            child: Icon(icon, color: Theme.of(context).primaryColorDark, size: 24),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:  TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 16,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style:  TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 14,
                    fontFamily: 'Segoe_UI',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double height;
  final double width;

  const ShimmerBox({
    super.key,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    );
  }
}


