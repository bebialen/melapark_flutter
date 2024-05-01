import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/widgets.dart';
import 'package:map_launcher/map_launcher.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/router_constants.dart';

import 'package:winpark/models/getorgdetails.dart';
import 'package:winpark/models/getparkingslist_model.dart'
    as ParkingsListResponse;
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/pilltag.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/ribbonbutton.dart';
import 'dart:convert';

import '../../core/constants/notificationconstants.dart';
import '../Custom_list.dart';

class DummyParkingspaceScreen extends StatefulWidget {
  final ParkingsListResponse.ParkingsListResponse? parkingsList;
  final String token;
  final Organization organization;
  final double? lat;
  final double? lng;

  DummyParkingspaceScreen({
    Key? key,
    this.parkingsList,
    required this.token,
    required this.organization,
    this.lat,
    this.lng,
  }) : super(key: key);

  @override
  _DummyParkingspaceScreenState createState() =>
      _DummyParkingspaceScreenState();
}

class _DummyParkingspaceScreenState extends State<DummyParkingspaceScreen> {
  int _selectedIndex = 0;
  CarouselController _carouselController = CarouselController();

  @override
  Widget build(BuildContext context) {
    int maxLength = 20;
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        height: 220,
        child: Column(
          children: [
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 180),
                  RibbonButton(
                    text: 'Booknow',
                    onTap: () {
                      navigateToBookingPage(_selectedIndex);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 50),
            Card(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 70, vertical: 20),
                child: Column(
                  children: [
                    const Text(
                      'Value added services',
                      overflow: TextOverflow.clip,
                    ),
                    const SizedBox(height: 20),
                    PillTag(text: 'null'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: BlocBuilder<RemoteGetParkingsListBloc,
                  RemoteGetParkingsListState>(builder: (_, state) {
                if (state is RemoteGetParkingsListLoading) {
                  return const Center(child: CupertinoActivityIndicator());
                  // return const Center(child: ProfileWidget());
                }
                if (state is RemoteGetParkingsListError) {
                  return const Center(child: Icon(Icons.refresh));
                }
                if (state is RemoteGetParkingsListDone) {
                  print('this is from corousal ----------');
                  print(state.getParkingsListApiResponse
                      ?.parkingSpaces[_selectedIndex].imageUrl);
                  return CarouselSlider.builder(
                    itemCount: state.getParkingsListApiResponse
                        ?.parkingSpaces[_selectedIndex].imageUrl.length,
                    itemBuilder: (context, index, realIndex) {
                      final parkingSpace = state.getParkingsListApiResponse
                          ?.parkingSpaces[_selectedIndex];
                      final imageUrl = state.getParkingsListApiResponse
                          ?.parkingSpaces[_selectedIndex].imageUrl[index];
                      return Stack(
                        children: [
                          Image.network(
                            imageUrl ?? "",
                            fit: BoxFit.fill,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                          Positioned(
                            left: 10,
                            top: 10,
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.green,
                                      // borderRadius: BorderRadius.all(Radius.circular(10)),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    GoRouter.of(context).go('/home');
                                  },
                                  icon: const Icon(
                                    Icons.arrow_back,
                                    color: Colors.white,
                                  ),
                                  highlightColor: Colors.cyanAccent,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom:
                                10, // Adjust position of the container vertically
                            left:
                                10, // Adjust position of the container horizontally
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 0), // Adjust padding as needed
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on,
                                          color: Colors.white),
                                      const SizedBox(width: 5),
                                      Text(
                                        parkingSpace!.location,
                                        textAlign: TextAlign.start,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const Icon(Icons.timer_outlined,
                                          color: Colors.white),
                                      const Text(
                                        'Timing 24/7',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                    carouselController: _carouselController,
                    options: CarouselOptions(
                      viewportFraction: 1,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      enableInfiniteScroll: true,
                      autoPlayInterval: const Duration(seconds: 1),
                      autoPlayAnimationDuration:
                          const Duration(milliseconds: 2000),
                      pauseAutoPlayOnTouch: true,
                      enlargeCenterPage: false,
                      scrollPhysics: const PageScrollPhysics(),
                      pageSnapping: false,
                    ),
                  );
                }
                return const SizedBox(
                  child: Text('No profile Details available'),
                );
              })),
          Expanded(child: BlocBuilder<RemoteGetParkingsListBloc,
              RemoteGetParkingsListState>(builder: (_, state) {
            if (state is RemoteGetParkingsListLoading) {
              return const Center(child: CupertinoActivityIndicator());
              // return const Center(child: ProfileWidget());
            }
            if (state is RemoteGetParkingsListError) {
              return const Center(child: Icon(Icons.refresh));
            }
            if (state is RemoteGetParkingsListDone) {
              print('This is from list view builder:----------');
              print(state.getParkingsListApiResponse?.parkingSpaces[1]);

              return ListView.builder(
                padding: EdgeInsets.zero,
                itemCount:
                    state.getParkingsListApiResponse?.parkingSpaces.length ,
                itemBuilder: (context, index) {
                  final parkingspace =
                      state.getParkingsListApiResponse?.parkingSpaces[index];
                  return Card(
                    color: Colors.white,
                    margin:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border(
                              left: BorderSide(
                                  width: 12,
                                  color: _selectedIndex == index
                                      ? Colors.green
                                      : Colors.white))),
                      child: ListTile(
                        tileColor: Colors.white,
                        // contentPadding: const EdgeInsets.fromLTRB(0, 10, 30, 10),
                        // leading: Container(
                        //   // padding: EdgeInsets.fromLTRB(0,0,10, 0),
                        //   width: 12,
                        //   height: 200,
                        //   color: _selectedIndex == index
                        //       ? green_lg
                        //       : Colors.transparent,
                        // ),
                        title: Container(
                          child: Row(children: [
                            IconButton(
                              onPressed: () {
                                double lat = state.getParkingsListApiResponse
                                        ?.parkingSpaces[index].latitude ??
                                    0.0;
                                double lng = state.getParkingsListApiResponse
                                        ?.parkingSpaces[index].longitude ??
                                    0.0;
                                MapsLauncher.launchCoordinates(
                                    lat, lng, 'your Destination is  here');
                              },
                              icon: const Icon(Icons.location_on),
                            ),
                            Expanded(
                              child: Wrap(
                                children: [
                                  Text(
                                    parkingspace?.parkingSpaceName ?? "",
                                    // overflow: TextOverflow.fade,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ]),
                        ),
                        subtitle: const Row(children: [
                          Icon(Icons.car_repair, color: Colors.green),
                          SizedBox(width: 5),
                          Icon(Icons.directions_bike_outlined,
                              color: Colors.green),
                          SizedBox(width: 5),
                          Icon(Icons.motorcycle, color: Colors.green),
                        ]),

                        trailing: Column(
                          children: [
                            const SizedBox(width: 10),
                            Text(
                              parkingspace?.availability != 0
                                  ? 'Available'
                                  : 'Not Available',
                              style: const TextStyle(color: Colors.lightGreen),
                            ),
                            const SizedBox(height: 20),
                            Text(parkingspace!.distanceInKm),
                          ],
                        ),
                        onTap: () {
                          context.pushNamed(RouterPath.bookingPage,
                              extra: widget.organization,
                              queryParameters: {
                                "parkingSpaceId": state
                                    .getParkingsListApiResponse
                                    ?.parkingSpaces[index]
                                    .parkingSpaceId
                              });
                          setState(() {
                            _selectedIndex = index;
                            _carouselController.animateToPage(index);
                          });
                        },
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox(
              child: Text('No profile Details available'),
            );
          })),
        ],
      ),
    );
  }

  void navigateToBookingPage(int index) {
    GoRouter.of(context).go('/booking-page');
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) =>Placeholder(selectedIndex: index),
    //   ),
    // );
  }

//models
}
