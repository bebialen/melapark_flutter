import 'dart:ui';
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/models/getparkingslist_model.dart'
    as ParkingsListResponse;
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/pilltag.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/ribbonbutton.dart';

int selectedIndex = 0;


CarouselController carouselController = CarouselController();

class DummyParkingspaceScreen extends StatefulWidget {
  final ParkingsListResponse.ParkingsListResponse? parkingsList;
  final String token;
  final Organization? organization;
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

  @override
  Widget build(BuildContext context) {
    int maxLength = 20;
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: Container(
        height: 200,
        // padding: const EdgeInsets.symmetric(vertical: 40,horizontal: 40),
        child: BlocBuilder<RemoteGetParkingsListBloc,
            RemoteGetParkingsListState>(
          builder: (_, state) {
            if (state is RemoteGetParkingsListLoading) {
              return const Center(child: CupertinoActivityIndicator());
            }
            if (state is RemoteGetParkingsListError) {
              return const Center(child: Icon(Icons.refresh));
            }
            if (state is RemoteGetParkingsListDone) {
              final valueServices = state.getParkingsListApiResponse!
                  .parkingSpaces[_selectedIndex].vas;
              final parking = state.getParkingsListApiResponse!.parkingSpaces[_selectedIndex];
              print("the available parkings are ${state.getParkingsListApiResponse!.parkingSpaces[_selectedIndex].availability}");

                // final vasList = valueServices.split(',');
                // return Container(
                //   decoration: BoxDecoration(
                //     color: booking_white,
                //     borderRadius: BorderRadius.only(
                //       topRight: Radius.circular(25),
                //       topLeft: Radius.circular(25),
                //     ),
                //     boxShadow: [
                //       BoxShadow(
                //           color: semiblackshade,
                //           spreadRadius: 5,
                //           blurRadius: 10),
                //     ],
              final vasList = valueServices.split(',');
              return Container(
                decoration: BoxDecoration(
                  color: booking_white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(25),
                    topLeft: Radius.circular(25),
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: semiblackshade,
                        spreadRadius: 5,
                        blurRadius: 10),
                  ],
                ),

                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(width: 8),
                          const Text(
                            'About',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(width: 145),
                          Visibility(
                            visible: widget.organization?.reservation !=0,
                            child: RibbonButton(
                              text: 'Book now',
                              onTap: () {
                                print('----------widget.organization.reservation---------${widget.organization?.reservation}');
                                final parkingSpaces = state.getParkingsListApiResponse!.parkingSpaces;
                                final parkingSpace = parkingSpaces[selectedIndex];
                                print('getparkingList APi response parkingSpace :${parkingSpace.parkingSpaceName.toString()}');
                                print('getparkingList APi response  parkingSpaceId:${parkingSpace.parkingSpaceId.toString()}');
                                print('getparkingList APi response  :${parkingSpace.availability}');
                                if (parkingSpace.availability != 0) {
                                  context.pushNamed(RouterPath.bookingPage,
                                      extra: widget.organization,
                                      queryParameters: {
                                        "parkingSpaceId": state
                                            .getParkingsListApiResponse
                                            ?.parkingSpaces[selectedIndex]
                                            .parkingSpaceId,
                                        "parkingSpaceName": state
                                            .getParkingsListApiResponse
                                            ?.parkingSpaces[selectedIndex]
                                            .parkingSpaceName
                                      });
                                }else{
                                  showBottomDialog(context);
                                }
                              },
                            ),
// <<<<<<< HEAD
//                           ],
//                         ),
//                         const SizedBox(height: 25),
//                         Card(
//                           color: booking_white,
//                           shadowColor: background_black,
//                           child: Container(
//                             padding: const EdgeInsets.fromLTRB(0, 10, 0, 40),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     SizedBox(
//                                       width: 5,
//                                     ),
//                                     const Text(
//                                       'Value added services',
//                                       overflow: TextOverflow.clip,
//                                       style: TextStyle(
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(height: 20),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     const SizedBox(width: 10),
//                                     SingleChildScrollView(
//                                       scrollDirection: Axis.horizontal,
//                                       child: Row(
//                                         children: List.generate(
//                                           vasList.length,
//                                           (index) {
//                                             // final valueServices1 = state.getParkingsListApiResponse!
//                                             //     .parkingSpaces[_selectedIndex].vas;
//                                             // print('the response is${valueServices1}');
//                                             //     print(valueServices);
//                                             return Padding(
//                                                 padding: EdgeInsets.fromLTRB(
//                                                     0, 0, 5, 0),
//                                                 child: PillTag(
//                                                     text: vasList[index]));
// =======
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Card(
                        color: booking_white,
                        shadowColor: background_black,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(0, 10, 0, 40),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 5,
                                  ),
                                  const Text(
                                    'Value added services',
                                    overflow: TextOverflow.clip,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 10),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: List.generate(
                                        vasList.length,
                                        (index) {
                                          // final valueServices1 = state.getParkingsListApiResponse!
                                          //     .parkingSpaces[_selectedIndex].vas;
                                          // print('the response is${valueServices1}');
                                          //     print(valueServices);
                                          return Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                  0, 0, 5, 0),
                                              child: PillTag(
                                                  text: vasList[index]));


                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                ),
              );
            }
            return const SizedBox(
                child: Text('No profile Details available'));
          },
        ),
      ),
      body: CustomScrollView(
        slivers: [

          BlocBuilder<RemoteGetParkingsListBloc, RemoteGetParkingsListState>(
            builder: (_, state) {
              if (state is RemoteGetParkingsListLoading) {
                return SliverToBoxAdapter(
                    child: Center(child: CupertinoActivityIndicator()));
              }
              if (state is RemoteGetParkingsListError) {
                return const SliverToBoxAdapter(
                    child: Center(child: Icon(Icons.refresh)));
              }
              if (state is RemoteGetParkingsListDone) {
                final parkingSpaces =
                    state.getParkingsListApiResponse!.parkingSpaces;
                return SliverAppBar(
                  automaticallyImplyLeading: false,
                  pinned: true,
                  backgroundColor: green,
                  expandedHeight: 200,
                  leading: Positioned(
                    child: Stack(
                      children: [
                        Positioned.fill(
                          left: 15,
                          right: 15,
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: booking_green,
                            ),
                          ),
                        ),
                        Center(
                          child: IconButton(
                            onPressed: () {
                              GoRouter.of(context).go('/home');
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                              color: booking_white,
                            ),
                            highlightColor: cyanacc,
                          ),
                        )
                      ],
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    title: Container(
                      padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 20,
                            child: IconButton(
                              onPressed: () {
                                double lat =
                                    parkingSpaces[selectedIndex].latitude ??
                                        0.0;
                                double lng =
                                    parkingSpaces[selectedIndex].longitude ??
                                        0.0;
                                MapsLauncher.launchCoordinates(
                                    lat, lng, 'Your Destination is here');
                              },
                              iconSize: 15,
                              icon: Icon(Icons.location_on),
              padding: EdgeInsets
                                  .zero, // This line might not be necessary, but you can keep it for clarity
                              constraints:
                                  BoxConstraints(), // This line might not be necessary, but you can keep it for clarity
                              color: booking_white,
                            ),
                          ),
                          Text(
                            parkingSpaces[selectedIndex].location,
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                              color: booking_white,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.access_time_outlined,
                            color: booking_white,
                            size: 15,
                          ),
                          const SizedBox(width: 3),
                          const Text(
                            'Timing 24/7',

                            style: TextStyle(
                              color: booking_white,
                              fontSize: 10,
                            ),

                          ),

                        ],
                      ),
                    ),
                    background: Container(
                      padding: EdgeInsets.fromLTRB(0, 35, 0, 0),
                      child: CarousalWidget(

                        imageUrls:
                        parkingSpaces[selectedIndex].imageUrl,
                        latitude: parkingSpaces[selectedIndex]
                            .latitude ??
                            0.0,
                        longitude: parkingSpaces[selectedIndex]
                            .longitude ??
                            0.0,

                      ),
                    ),
                    stretchModes: [StretchMode.fadeTitle],
                    collapseMode: CollapseMode.parallax,
                    titlePadding: EdgeInsets.symmetric(horizontal: 10),
                  ),
                );
              }
              return const SliverToBoxAdapter(
                  child: Text('No profile Details available'));
            },
          ),

          BlocBuilder<RemoteGetParkingsListBloc, RemoteGetParkingsListState>(
            builder: (_, state) {
              if (state is RemoteGetParkingsListLoading) {
                return SliverToBoxAdapter(child: CupertinoActivityIndicator());
              }
              if (state is RemoteGetParkingsListError) {
                return const SliverToBoxAdapter(child: Icon(Icons.refresh));
              }
              if (state is RemoteGetParkingsListDone) {
                final parkingSpaces =
                    state.getParkingsListApiResponse!.parkingSpaces;
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final parkingSpace = parkingSpaces[index];
                      return Card(
                        color: booking_white,
                        margin: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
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
                                color: selectedIndex == index
                                    ? green
                                    : booking_white,
                              ),
                            ),
                          ),
                          child: ListTile(
                            tileColor: booking_white,
                            title: Container(
                              child: Row(
                                children: [
                                  IconButton(
                                    onPressed: () {

                                      double lat =
                                          parkingSpace.latitude ?? 0.0;
                                      double lng =
                                          parkingSpace.longitude ?? 0.0;
                                      MapsLauncher.launchCoordinates(
                                          lat, lng,
                                          'Your Destination is here');

                                    },
                                    icon: const Icon(Icons.location_on),
                                  ),
                                  Wrap(
                                    children: [
                                      Text(
                                        parkingSpace.parkingSpaceName ??
                                            "",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            subtitle: Row(
                              children: [
                                SizedBox(width: 5),
                                Image.asset('assets/images/icon_bike_new.png',

                                    height: 20, width: 20),
                                SizedBox(width: 5),
                                Image.asset('assets/images/rickshaw_icon.png',
                                    height: 20,
                                    width: 20,
                                    color: booking_green),
                                SizedBox(width: 5),
                                Image.asset('assets/images/car.png',
                                    height: 25,
                                    width: 25,
                                    color:booking_green),
                              ],
                            ),
                            trailing: Column(
                              children: [
                                const SizedBox(height: 10),
                                Text(
                                  parkingSpace.availability != 0
                                      ? 'Available'
                                      : 'Full',
                                  style: TextStyle(

                                      fontStyle: FontStyle.italic,
                                      color: parkingSpace.availability != 0
                                          ? booking_green
                                          : red),
                                ),
                                const SizedBox(height: 14),
                                Text(parkingSpace.distanceInKm),
                              ],
                            ),
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                                carouselController.animateToPage(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                    childCount: parkingSpaces.length,
                  ),
                );
              }
              return const SliverToBoxAdapter(
                child: Text('No profile Details available'),
              );
            },
          )
        ],
      ),
    );
  }

  void showBottomDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      barrierColor:
      Colors.transparent, // Use a transparent background for the sheet
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Container(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context)
                    .viewInsets
                    .bottom), // Adjust for any keyboard
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(4)),
              color: booking_grey500,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Text(
                        'Parking not available.',
                        style: TextStyle(color: booking_white, fontSize: 14,fontFamily: 'Segoe UI'),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'CLOSE',
                      style: TextStyle(color: green_light, fontSize: 14,fontFamily: 'Segoe UI'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      isScrollControlled:
      true, // Allows the bottom sheet to adjust to the keyboard height
    );
  }

  void navigateToBookingPage(int index) {
    GoRouter.of(context).go('/booking-page');
  }
}

class CarousalWidget extends StatelessWidget {
  final List<String> imageUrls;
  final double latitude;
  final double longitude;

  const CarousalWidget({
    Key? key,
    required this.imageUrls,
    required this.latitude,
    required this.longitude,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: imageUrls.length,
      itemBuilder: (context, index, realIndex) {
        final imageUrl = imageUrls[index];
        return Stack(
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Container(
              padding: EdgeInsets.fromLTRB(0, 80, 0, 0),
              child: Center(
                child: DotsIndicator(
                  dotsCount: imageUrls.length,
                  position: index.toDouble(),
                  decorator: DotsDecorator(

                    // Inactive dot colors
                    activeColor: background_black,
                    // Àctive dot colors
                  ),
                ),
              ),
            ),
          ],
        );
      },
      carouselController: carouselController,
      options: CarouselOptions(
        viewportFraction: 1,
        onPageChanged: (index, reason) {},
        enableInfiniteScroll: false,
        autoPlayInterval: const Duration(seconds: 10),
        autoPlay: true,
        autoPlayAnimationDuration: const Duration(milliseconds: 2),
        pauseAutoPlayOnTouch: true,
        enlargeCenterPage: false,
        scrollPhysics: const PageScrollPhysics(),
        pageSnapping: false,
      ),
    );
  }
}
