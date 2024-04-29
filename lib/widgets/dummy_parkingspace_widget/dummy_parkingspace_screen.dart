import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/models/getparkingslist_model.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/pilltag.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/ribbonbutton.dart';
import 'dart:convert';

import '../../core/constants/notificationconstants.dart';

class DummyParkingspaceScreen extends StatefulWidget {
  final ParkingsListResponse? parkingsList;
  final String token;
  final String orgId;
  final double? lat;
  final double? lng;

  DummyParkingspaceScreen({
    Key? key,
    this.parkingsList,
    required this.token,
    required this.orgId,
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
                  return CarouselSlider.builder(
                    itemCount: state.getParkingsListApiResponse
                        ?.parkingSpaces[_selectedIndex].imageUrl.length,
                    itemBuilder: (context, index, realIndex) {
                      final parkingSpace = state.getParkingsListApiResponse
                          ?.parkingSpaces[_selectedIndex];
                      final imageUrl = state.getParkingsListApiResponse
                          ?.parkingSpaces[_selectedIndex].imageUrl[index];
                      return Column(
                        children: [
                          Image.network(
                            imageUrl ?? "",
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 200,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(parkingSpace!.location),
                            ],
                          )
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
                      autoPlayInterval: const Duration(seconds: 7),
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
              return ListView.builder(
                itemCount:
                    state.getParkingsListApiResponse?.parkingSpaces.length,
                itemBuilder: (context, index) {
                  final parkingspace =
                      state.getParkingsListApiResponse?.parkingSpaces[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.fromLTRB(0, 10, 30, 10),
                      leading: Container(
                        width: 12,
                        height: 400,
                        color: _selectedIndex == index
                            ? Colors.lightGreen
                            : Colors.transparent,
                      ),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const IconButton(
                              onPressed: null, icon: Icon(Icons.location_on)),
                          Text(
                            parkingspace?.parkingSpaceName ?? "",
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Container(
                        padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                        child: const Row(children: [
                          Icon(Icons.car_repair, color: Colors.lightGreen),
                          SizedBox(width: 5),
                          Icon(Icons.directions_bike_outlined,
                              color: Colors.lightGreen),
                          SizedBox(width: 5),
                          Icon(Icons.motorcycle, color: Colors.lightGreen)
                        ]),
                      ),
                      trailing: Column(
                        children: [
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
                        setState(() {
                          _selectedIndex = index;
                          _carouselController.animateToPage(index);
                        });
                      },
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
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) =>Placeholder(selectedIndex: index),
    //   ),
    // );
  }

//models
}
