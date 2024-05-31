import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/models/getparkingslist_model.dart' as ParkingsListResponse;
import 'package:winpark/models/booking_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/pilltag.dart';
import '../../core/constants/router_constants.dart';

int selectedIndex = 0;

CarouselController carouselController = CarouselController();

class DummyParkingspaceScreen extends StatefulWidget {
  final ParkingsListResponse.ParkingsListResponse? parkingsList;
  final Organization? organization;

  DummyParkingspaceScreen({
    Key? key,
    this.parkingsList,
    required this.organization,
  }) : super(key: key);

  @override
  _DummyParkingspaceScreenState createState() =>
      _DummyParkingspaceScreenState();
}

class _DummyParkingspaceScreenState extends State<DummyParkingspaceScreen> {
  int _selectedIndex = 0;

  double interpolate(double input, double inputStart, double inputEnd, double outputStart, double outputEnd) {
    if (input <= inputStart) {
      return outputStart;
    } else if (input >= inputEnd) {
      return outputEnd;
    } else {
      double t = (input - inputStart) / (inputEnd - inputStart);
      return outputStart + t * (outputEnd - outputStart);
    }
  }

  @override
  Widget build(BuildContext context) {
    int maxLength = 20;
    return Scaffold(
      extendBody: false,
      bottomNavigationBar: Container(
        height: 200,
        // padding: const EdgeInsets.symmetric(vertical: 40,horizontal: 40),
        child:
            BlocBuilder<RemoteGetParkingsListBloc, RemoteGetParkingsListState>(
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
              final parking = state
                  .getParkingsListApiResponse!.parkingSpaces[_selectedIndex];

              final vasList = valueServices.split(',');
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).bottomAppBarTheme.color,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(25),
                    topLeft: Radius.circular(25),
                  ),
                  boxShadow: const [
                    BoxShadow(
                        color: semiblackshade, spreadRadius: 5, blurRadius: 10),
                  ],
                ),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: Text(
                                  AppLocalizations.of(context)!.about,
                                  style: TextStyle(
                                      color: Theme.of(context).primaryColorDark,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.fromLTRB(7, 0, 0, 0),
                                child: Text(
                                  parking.about,
                                  style: TextStyle(
                                      color: Theme.of(context).secondaryHeaderColor,
                                      fontWeight: FontWeight.w200,
                                      fontSize: 15),
                                ),
                              ),
                            ],
                          ),

                          // const SizedBox(width: 145),
                          Visibility(
                            visible: widget.organization?.reservation != 0,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor:
                                      booking_green, // Button text color
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.0, vertical: 8.0),
                                ),
                                onPressed: () {
                                  final parkingSpaces = state
                                      .getParkingsListApiResponse!
                                      .parkingSpaces;
                                  final parkingSpace =
                                      parkingSpaces[selectedIndex];

                                  if (parkingSpace.availability != 0) {
                                    context.pushNamed(
                                      RouterPath.bookingPage,
                                      extra: widget.organization,
                                      queryParameters: {
                                        "parkingSpaceId": state
                                            .getParkingsListApiResponse
                                            ?.parkingSpaces[selectedIndex]
                                            .parkingSpaceId,
                                        "parkingSpaceName": state
                                            .getParkingsListApiResponse
                                            ?.parkingSpaces[selectedIndex]
                                            .parkingSpaceName,
                                        "vehicleType": state
                                            .getParkingsListApiResponse
                                            ?.parkingSpaces[selectedIndex]
                                            .vehicleType,
                                      },
                                    );
                                  } else {
                                    showBottomDialog(context);
                                  }
                                },
                                child:
                                    Text(AppLocalizations.of(context)!.bookNow),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // const SizedBox(height: 25),
                      Card(
                        color: Theme.of(context).cardTheme.color,
                        shadowColor: Theme.of(context).cardTheme.color,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(0, 10, 0, 40),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!.vat,
                                    overflow: TextOverflow.clip,
                                    style: const TextStyle(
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
                                          return Padding(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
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
            return SizedBox(
                child: Text(AppLocalizations.of(context)!.noProfile));
          },
        ),
      ),
      body: CustomScrollView(
        slivers: [
          BlocBuilder<RemoteGetParkingsListBloc, RemoteGetParkingsListState>(
            builder: (_, state) {
              if (state is RemoteGetParkingsListLoading) {
                return const SliverToBoxAdapter(
                    child: Center(child: CupertinoActivityIndicator()));
              }
              if (state is RemoteGetParkingsListError) {
                return const SliverToBoxAdapter(
                    child: Center(child: Icon(Icons.refresh)));
              }
              if (state is RemoteGetParkingsListDone) {
                final parkingSpaces =
                    state.getParkingsListApiResponse!.parkingSpaces;
                double maxHeight = 0;
                return SliverAppBar(
                  automaticallyImplyLeading: false,
                  pinned: true,
                  backgroundColor: Theme.of(context).primaryColorDark,
                  expandedHeight: 200,
                  leading: Stack(
                    children: [
                      Positioned.fill(
                        left: 15,
                        right: 15,
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).primaryColorDark,
                          ),
                        ),
                      ),
                      Center(
                        child: IconButton(
                          onPressed: () {
                            GoRouter.of(context).go('/home');
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Theme.of(context).cardTheme.color,
                          ),
                          highlightColor: cyanacc,
                        ),
                      )
                    ],
                  ),
                  flexibleSpace: LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) {
                          var top = constraints.biggest.height;
                      if(maxHeight == 0) {
                        maxHeight = top;
                      }





                      return FlexibleSpaceBar(
                        centerTitle: false,
                        titlePadding: EdgeInsets.only(
                          bottom: 0,
                          left:20,

                        ),
                        title: LayoutBuilder(
                          builder: (BuildContext context, BoxConstraints constraints) {
                            var collapsedHeight =
                                kToolbarHeight + MediaQuery.of(context).padding.top;


                            double xOffset = interpolate(top, collapsedHeight, maxHeight, 30, 0);
print(xOffset);
                            return Container(

                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Transform.translate(
                                    offset: Offset(xOffset, 0),
                                    child: Text(
                                      widget.organization!.orgname,
                                      textAlign: TextAlign.start,
                                      style: TextStyle(

                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),

                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 20,
                                        child: IconButton(
                                          onPressed: () {
                                            double lat =
                                                parkingSpaces[selectedIndex]
                                                        .latitude ??
                                                    0.0;
                                            double lng =
                                                parkingSpaces[selectedIndex]
                                                        .longitude ??
                                                    0.0;
                                            MapsLauncher.launchCoordinates(
                                                lat,
                                                lng,
                                                AppLocalizations.of(context)!
                                                    .destination);
                                          },
                                          iconSize: 15,
                                          icon: const Icon(Icons.location_on),
                                          padding: EdgeInsets
                                              .zero, // This line might not be necessary, but you can keep it for clarity
                                          constraints:
                                              const BoxConstraints(), // This line might not be necessary, but you can keep it for clarity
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
                                      Text(
                                        AppLocalizations.of(context)!.timing,
                                        style: const TextStyle(
                                          color: booking_white,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Text('hello')
                                ],
                              ),
                            );
                          }
                        ),
                        background: Container(
                          padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
                          child: CarousalWidget(
                            imageUrls: parkingSpaces[selectedIndex].imageUrl,
                            latitude:
                                parkingSpaces[selectedIndex].latitude ?? 0.0,
                            longitude:
                                parkingSpaces[selectedIndex].longitude ?? 0.0,
                          ),
                        ),
                      );
                    },
                  ),
                );
              }
              return SliverToBoxAdapter(
                  child: Text(AppLocalizations.of(context)!.noProfile));
            },
          ),
          BlocBuilder<RemoteGetParkingsListBloc, RemoteGetParkingsListState>(
            builder: (_, state) {
              if (state is RemoteGetParkingsListLoading) {
                return const SliverToBoxAdapter(
                    child: CupertinoActivityIndicator());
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
                      print(
                          'parkingSpace-------${parkingSpace.vehicleType.toString()}');
                      return Card(
                        color: Theme.of(context).cardTheme.color,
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
                                    ? Colors.green
                                    : (Theme.of(context).cardTheme.color ??
                                        Colors.transparent),
                              ),
                            ),
                          ),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                                carouselController.animateToPage(index);
                              });
                            },
                            child: ListTile(
                              tileColor: Theme.of(context).cardTheme.color,
                              title: Container(
                                padding: EdgeInsets.only(top: 10),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        double lat =
                                            parkingSpace.latitude ?? 0.0;
                                        double lng =
                                            parkingSpace.longitude ?? 0.0;
                                        MapsLauncher.launchCoordinates(
                                          lat,
                                          lng,
                                          AppLocalizations.of(context)!
                                              .destination,
                                        );
                                      },
                                      icon: Icon(
                                        Icons.location_on,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      children: [
                                        Text(
                                          parkingSpace.parkingSpaceName ?? "",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                            color:
                                                Theme.of(context).primaryColor,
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
                                  const SizedBox(width: 5),
                                  if (parkingSpace.vehicleType
                                      .contains('"Bike"')) ...[
                                    Image.asset(
                                      'assets/images/icon_bike_new.png',
                                      height: 20,
                                      width: 20,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                    const SizedBox(width: 5),
                                  ],
                                  if (parkingSpace.vehicleType
                                      .contains('"Auto"')) ...[
                                    Image.asset(
                                      'assets/images/rickshaw_icon.png',
                                      height: 20,
                                      width: 20,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                    const SizedBox(width: 5),
                                  ],
                                  if (parkingSpace.vehicleType
                                      .contains('"Car"')) ...[
                                    Image.asset(
                                      'assets/images/car.png',
                                      height: 25,
                                      width: 25,
                                      color: Theme.of(context).primaryColorDark,
                                    ),
                                    const SizedBox(width: 5),
                                  ],
                                ],
                              ),
                              trailing: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    parkingSpace.availability != 0
                                        ? AppLocalizations.of(context)!
                                            .available
                                        : AppLocalizations.of(context)!.full,
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: parkingSpace.availability != 0
                                          ? booking_green
                                          : red,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    parkingSpace.distanceInKm,
                                    style: TextStyle(
                                        color: Theme.of(context).cardColor),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: parkingSpaces.length,
                  ),
                );
              }
              return SliverToBoxAdapter(
                child: Text(AppLocalizations.of(context)!.noProfile),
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
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        AppLocalizations.of(context)!.noParkAv,
                        style: const TextStyle(
                            color: booking_white,
                            fontSize: 14,
                            fontFamily: 'Segoe UI'),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      AppLocalizations.of(context)!.close,
                      style: const TextStyle(
                          color: green_light,
                          fontSize: 14,
                          fontFamily: 'Segoe UI'),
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
              padding: const EdgeInsets.fromLTRB(0, 80, 0, 0),
              child: Center(
                child: DotsIndicator(
                  dotsCount: imageUrls.length,
                  position: index.toDouble(),
                  decorator: const DotsDecorator(
                    //Inactive dot colors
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
