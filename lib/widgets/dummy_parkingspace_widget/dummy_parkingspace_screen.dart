import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider_plus/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/models/getparkingslist_model.dart' as ParkingsListResponse;
import 'package:parkochi/models/booking_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:parkochi/widgets/dummy_parkingspace_widget/pilltag.dart';
import '../../blocks/getparkingspaceDetails/remote_getparkingslist_event.dart';
import '../../core/constants/router_constants.dart';
import '../background_img_widget.dart';


class DummyParkingspaceScreen extends StatefulWidget {
  final ParkingsListResponse.ParkingsListResponse? parkingsList;
  final Organization? organization;
  final bool? isLocation;
  DummyParkingspaceScreen({
    Key? key,
    this.parkingsList,
    required this.organization,
    this.isLocation,
  }) : super(key: key);

  @override
  _DummyParkingspaceScreenState createState() =>
      _DummyParkingspaceScreenState();
}

class _DummyParkingspaceScreenState extends State<DummyParkingspaceScreen> {
  int _selectedIndex = 0;
  bool _isButtonDisabled = false;
  Timer? _refreshTimer;

  double interpolate(double input, double inputStart, double inputEnd,
      double outputStart, double outputEnd) {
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
  void initState() {
    super.initState();
    _startRefreshTimer();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _startRefreshTimer() {
    _refreshTimer = Timer.periodic(Duration(seconds: 15), (timer) {
      _refreshParkingsList();
    });
  }

  void _stopRefreshTimer() {
    if (_refreshTimer != null) {
      _refreshTimer!.cancel();
      _refreshTimer = null;
    }
  }

  Future<void> _refreshParkingsList() async {
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
    String? orgid = widget.organization?.id.toString();
    final bloc = BlocProvider.of<RemoteGetParkingsListBloc>(context);

    if (!isLocationEnabled) {
      bloc.add(GetParkingsList(" ", " ", orgid!));
      return;
    }
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      bloc.add(GetParkingsList(
          position.latitude.toString(), position.longitude.toString(), orgid!));
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    CarouselSliderController controller = CarouselSliderController();

    return Scaffold(
      extendBody: false,
      bottomNavigationBar: Container(
        height: 200,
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

              // final vasList = valueServices.split(',');
              final vasList = ["Feeder Bus","Metro"];
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).bottomAppBarTheme.color,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(25),
                    topLeft: Radius.circular(25),
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Theme.of(context).bottomAppBarTheme.shadowColor
                            as Color,
                        spreadRadius: 2,
                        blurRadius: 10),
                  ],
                ),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 15, 10, 0),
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
                                child: Center(
                                  child: GestureDetector(
                                    onTap: () {
                                      _showPopup(
                                          context,
                                          AppLocalizations.of(context)!.about,
                                          parking.about);
                                    },
                                    child: Text(
                                      AppLocalizations.of(context)!.about,
                                      style: TextStyle(
                                        color:
                                            Theme.of(context).primaryColorDark,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        fontFamily: 'Segoe UI',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  _showPopup(
                                      context,
                                      AppLocalizations.of(context)!.about,
                                      parking.about);
                                },
                                child: Container(
                                  padding: EdgeInsets.fromLTRB(7, 0, 0, 0),
                                  child: Text(
                                    parking.about.length > 30
                                        ? parking.about.substring(0, 30) + '...'
                                        : parking.about,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .secondaryHeaderColor,
                                      fontWeight: FontWeight.w200,
                                      fontSize: 15,
                                      fontFamily: 'Segoe UI',
                                    ),
                                  ),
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
                                  if (!_isButtonDisabled) {
                                    setState(() {
                                      _isButtonDisabled = true;
                                    });
                                    final parkingSpaces = state
                                        .getParkingsListApiResponse!
                                        .parkingSpaces;
                                    final parkingSpace =
                                        parkingSpaces[_selectedIndex];

                                    if (parkingSpace.availability != 0) {
                                      setState(() {
                                        _isButtonDisabled = false;
                                      });
                                      _stopRefreshTimer();
                                      context.pushNamed(
                                        RouterPath.bookingPage,
                                        extra: widget.organization,
                                        queryParameters: {
                                          "parkingSpaceId": state
                                              .getParkingsListApiResponse
                                              ?.parkingSpaces[_selectedIndex]
                                              .parkingSpaceId,
                                          "parkingSpaceName": state
                                              .getParkingsListApiResponse
                                              ?.parkingSpaces[_selectedIndex]
                                              .parkingSpaceName,
                                          "vehicleType": state
                                              .getParkingsListApiResponse
                                              ?.parkingSpaces[_selectedIndex]
                                              .vehicleType,
                                          "cancellation": state
                                              .getParkingsListApiResponse
                                              ?.organization
                                              .cancellation,
                                        },
                                      ).then(
                                        (value) => _startRefreshTimer(),
                                      );
                                    } else {
                                      showBottomDialog(context);
                                    }
                                  }
                                },
                                child: Text(AppLocalizations.of(context)!.book),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // const SizedBox(height: 25),
                      Card(
                        color: Theme.of(context).cardTheme.color,
                        shadowColor: Theme.of(context).cardTheme.shadowColor,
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
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Segoe UI"),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: List.generate(
                                          vasList.length,
                                          (index) {
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      0, 0, 5, 0),
                                              child:
                                              GestureDetector(
                                                onTap: (){
                                                  context.push(RouterPath.busRoutesScreen);
                                                },
                                                    child: PillTag(text: vasList[index],
                                                    //   onTap: (){
                                                    //
                                                    //
                                                    //
                                                    // },
                                                    ),
                                                  ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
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
      body: Stack(
        children: [
          CustomScrollView(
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
                                color: Colors.white,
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
                          if (maxHeight == 0) {
                            maxHeight = top;
                          }
                          return FlexibleSpaceBar(
                            centerTitle: false,
                            expandedTitleScale: 1.8,
                            titlePadding: EdgeInsets.only(
                              bottom: 0,
                              left: 20,
                            ),
                            title: LayoutBuilder(builder:
                                (BuildContext context, BoxConstraints constraints) {
                              var collapsedHeight = kToolbarHeight +
                                  MediaQuery.of(context).padding.top;

                              var imgUrl = state.getParkingsListApiResponse
                                  ?.parkingSpaces[_selectedIndex].imageUrl;

                              double xOffset = interpolate(
                                  top, collapsedHeight, maxHeight, 24, 0);
                              bool showDotsIndicator = true;
                              //dots indicator
                              if (top <= collapsedHeight / 0.7) {
                                showDotsIndicator = false;
                              } else {
                                showDotsIndicator = true;
                              }
                              return Container(
                                padding: EdgeInsets.fromLTRB(0, 5, 0, 0),
                                // decoration: BoxDecoration(color: Colors.grey),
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
                                            fontSize: 16,
                                            fontFamily: 'Segoe UI'),
                                      ),
                                    ),

                                    Container(
                                      padding: EdgeInsets.fromLTRB(0, 0, 0, 0),

                                      // height:15,
                                      // decoration: BoxDecoration(color:Colors.blue),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding:
                                                EdgeInsets.fromLTRB(0, 0, 0, 0),
                                            width: 15,
                                            height: 15,
                                            // decoration:BoxDecoration(
                                            //     color: Colors.green
                                            // ),
                                            child: IconButton(
                                              splashRadius: 0.0001,

                                              onPressed: () {
                                                double lat =
                                                    parkingSpaces[_selectedIndex]
                                                            .latitude ??
                                                        0.0;
                                                double lng =
                                                    parkingSpaces[_selectedIndex]
                                                            .longitude ??
                                                        0.0;
                                                MapsLauncher.launchCoordinates(
                                                    lat,
                                                    lng,
                                                    AppLocalizations.of(context)!
                                                        .destination);
                                              },
                                              iconSize: 12,
                                              icon: const Icon(Icons.location_on),

                                              padding: EdgeInsets
                                                  .zero, // This line might not be necessary, but you can keep it for clarity
                                              constraints: BoxConstraints(),

                                              color: booking_white,
                                            ),
                                          ),
                                          Text(
                                            parkingSpaces[_selectedIndex].location,
                                            textAlign: TextAlign.start,
                                            style: const TextStyle(
                                                color: booking_white,
                                                fontSize: 8,
                                                fontFamily: 'Segoe UI'),
                                          ),
                                          const SizedBox(width: 5),
                                          const Icon(
                                            Icons.access_time_outlined,
                                            color: booking_white,
                                            size: 12,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            AppLocalizations.of(context)!.timing,
                                            style: const TextStyle(
                                                color: booking_white,
                                                fontSize: 8,
                                                fontFamily: 'Segoe UI'),
                                          ),

                                          SizedBox(
                                            width: 45,
                                          ),

                                          // AnimatedOpacity(
                                          //   opacity: showDotsIndicator ? 1.0 : 0.0,
                                          //   duration: Duration(milliseconds: 700), // Adjust duration as needed
                                          //   child: Center(
                                          //     child: DotsIndicatorWidget(),
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ),

                                    // Text('hello')
                                  ],
                                ),
                              );
                            }),
                            background: Container(
                              padding: const EdgeInsets.fromLTRB(0, 35, 0, 0),
                              child: CarousalWidget(
                                imageUrls: parkingSpaces[_selectedIndex].imageUrl,
                                latitude:
                                    parkingSpaces[_selectedIndex].latitude ?? 0.0,
                                longitude:
                                    parkingSpaces[_selectedIndex].longitude ?? 0.0,
                                onPageChanged: (index) {
                                  setState(() {});
                                },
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
                    final parkingSpaces = state.getParkingsListApiResponse!.parkingSpaces;
                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final parkingSpace = parkingSpaces[index];
                          return Card(
                            color: Theme.of(context).cardTheme.color,
                            margin: const EdgeInsets.symmetric(
                                vertical: 15, horizontal: 10),
                            elevation: 10,

                            // shadowColor: Theme.of(context).cardTheme.shadowColor,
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
                                        : (Theme.of(context).cardTheme.color ??
                                        Colors.transparent),
                                  ),
                                ),
                              ),
                              child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedIndex = index;
                                      _selectedIndex = index;
                                    });
                                    controller.onReady.then((_) {
                                      controller.animateToPage(index);

                                      // Replace 3 with the desired index
                                    }).catchError((error) {});
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 5),
                                    child: Row(
                                      children: [
                                        // Location Button

                                        // Parking Space Name
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    width: 25,
                                                    height: 30,
                                                    padding:
                                                    EdgeInsets.only(right: 5),
                                                    child: IconButton(
                                                      onPressed: () {
                                                        double lat =
                                                            parkingSpace.latitude ??
                                                                0.0;
                                                        double lng = parkingSpace
                                                            .longitude ??
                                                            0.0;
                                                        MapsLauncher
                                                            .launchCoordinates(
                                                          lat,
                                                          lng,
                                                          AppLocalizations.of(
                                                              context)!
                                                              .destination,
                                                        );
                                                      },
                                                      constraints: BoxConstraints(),
                                                      padding: EdgeInsets.zero,
                                                      icon: Icon(
                                                        Icons.location_on,
                                                        color: Theme.of(context)
                                                            .primaryColor,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(width: 10),
                                                  Text(
                                                    parkingSpace.parkingSpaceName ??
                                                        "",
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    textAlign: TextAlign.start,
                                                    style: TextStyle(
                                                      color: Theme.of(context)
                                                          .primaryColor,
                                                      fontWeight: FontWeight.bold,
                                                      fontFamily: "Segoe UI",
                                                      fontSize: 12,
                                                      height: 4,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 5),

                                              // Vehicle Icons
                                              Row(
                                                children: [
                                                  if (parkingSpace.vehicleType
                                                      .contains('"Bike"')) ...[
                                                    Image.asset(
                                                      'assets/images/icon_bike_new.png',
                                                      height: 15,
                                                      width: 20,
                                                      color: Theme.of(context)
                                                          .primaryColorDark,
                                                    ),
                                                    const SizedBox(width: 5),
                                                  ],
                                                  if (parkingSpace.vehicleType
                                                      .contains('"Auto"')) ...[
                                                    Image.asset(
                                                      'assets/images/rickshaw_icon.png',
                                                      height: 20,
                                                      width: 20,
                                                      color: Theme.of(context)
                                                          .primaryColorDark,
                                                    ),
                                                    const SizedBox(width: 5),
                                                  ],
                                                  if (parkingSpace.vehicleType
                                                      .contains('"Car"')) ...[
                                                    Image.asset(
                                                      'assets/images/car.png',
                                                      height: 25,
                                                      width: 25,
                                                      color: Theme.of(context)
                                                          .primaryColorDark,
                                                    ),
                                                    const SizedBox(width: 5),
                                                  ],
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Availability Section
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              AppLocalizations.of(context)!
                                                  .available,
                                              style: TextStyle(
                                                color:
                                                Theme.of(context).primaryColor,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: "Segoe UI",
                                                fontSize: 11,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.fromLTRB(
                                                  0, 5, 0, 5),
                                              child: Material(
                                                elevation: 4, // Adds shadow
                                                shape: CircleBorder(

                                                ),
                                                child: CircleAvatar(
                                                  backgroundColor: Colors.white,
                                                  foregroundColor: Colors.white,
                                                  radius: 15,
                                                  child: Center(
                                                    child: Text(
                                                      parkingSpace.availability
                                                          .toString(),
                                                      textAlign: TextAlign.right,
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 12,
                                                        fontStyle: FontStyle.normal,
                                                        color: parkingSpace
                                                            .availability !=
                                                            0
                                                            ? booking_green
                                                            : red,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Text(
                                              widget.isLocation!
                                                  ? parkingSpace.distanceInKm
                                                  : "",
                                              style: TextStyle(
                                                height: 0,
                                                color: Theme.of(context).cardColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )),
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
          const BackgroundImageWidget(),
        ],
      ),
    );
  }

  void _showPopup(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            title,
            style: TextStyle(
              color: Theme.of(context).primaryColorDark,
              fontWeight: FontWeight.bold,
              fontSize: 15,
              fontFamily: 'Segoe UI',
            ),
          ),
          content: Text(content),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          surfaceTintColor: Theme.of(context).dialogBackgroundColor,
          shadowColor: Theme.of(context).bottomAppBarTheme.shadowColor,
          elevation: 5,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text(
                'OK',
                style: TextStyle(color: Theme.of(context).primaryColorDark),
              ),
            ),
          ],
        );
      },
    );
  }

  void showBottomDialog(BuildContext context) {
    final snackBar = SnackBar(
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.noParkAv,
              style: TextStyle(
                color: Theme.of(context).dialogBackgroundColor,
                fontSize: 13,
              ),
              textAlign: TextAlign.start,
            ),
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              setState(() {
                _isButtonDisabled = false;
              });
            },
            child: Text(
              AppLocalizations.of(context)!.close,
              style: const TextStyle(color: green_light, fontSize: 12),
            ),
          ),
        ],
      ),
      backgroundColor: booking_grey500,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      margin: EdgeInsets.only(
        left: 10,
        right: 10,
        bottom: 10,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar).closed.then((reason) {
      setState(() {
        _isButtonDisabled = false;
      });
    });
  }

  void navigateToBookingPage(int index) {
    GoRouter.of(context).go('/booking-page');
  }
}

class CarousalWidget extends StatefulWidget {
  final List<String> imageUrls;
  final double latitude;
  final double longitude;
  final ValueChanged<int> onPageChanged;

  const CarousalWidget({
    Key? key,
    required this.imageUrls,
    required this.latitude,
    required this.longitude,
    required this.onPageChanged,
  }) : super(key: key);

  @override
  _CarousalWidgetState createState() => _CarousalWidgetState();
}

class _CarousalWidgetState extends State<CarousalWidget> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          itemCount: widget.imageUrls.length,
          onPageChanged: (index) {
            setState(() {
              _currentPage = index;
            });
            widget.onPageChanged(index);
          },
          itemBuilder: (context, index) {
            return _buildImageItem(widget.imageUrls[index]);
          },
        ),
        if (widget.imageUrls.length > 1)
          Positioned(
            bottom: 8,
            right: 20,
            child: DotsIndicatorWidget(
              dotsCount: widget.imageUrls.length,
              position: _currentPage,
            ),
          ),
      ],
    );
  }

  Widget _buildImageItem(String imageUrl) {
    return Stack(
      children: [
        CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          placeholder: (context, url) =>
              Center(child: CupertinoActivityIndicator()),
          errorWidget: (context, url, error) => Icon(Icons.error),
        ),

        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(1),
                  Colors.transparent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [],
            ),
          ),
        ),
        // ShaderMask(
        //   shaderCallback: (rect) {
        //     return LinearGradient(
        //       begin: Alignment.bottomCenter,
        //       end: Alignment.topCenter,
        //       colors: [
        //         Colors.green, // Dark black at bottom
        //         Colors.white,
        //       ],
        //       stops: [0.1, 0.8],
        //     ).createShader(rect);
        //   },
        //   blendMode: BlendMode.modulate,
        //   child: Container(
        //       width: double.infinity,
        //       height: double.infinity,
        //       color: Colors.black.withOpacity(0.8),
        //       ),
        // ),
      ],
    );
  }
}

class DotsIndicatorWidget extends StatelessWidget {
  final int dotsCount;
  final int position;

  const DotsIndicatorWidget({
    Key? key,
    required this.dotsCount,
    required this.position,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(dotsCount, (index) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 3),
          height: 4,
          width: index == position ? 6 : 4,
          decoration: BoxDecoration(
            color: index == position ? Colors.white : Colors.grey,
            borderRadius: BorderRadius.circular(5),
          ),
        );
      }),
    );
  }
}

// class CarousalWidget extends StatelessWidget {
//   final List<String> imageUrls;
//   final double latitude;
//   final double longitude;
//   final ValueChanged<int> onPageChanged;
//
//   const CarousalWidget({
//     Key? key,
//     required this.imageUrls,
//     required this.latitude,
//     required this.longitude,
//     required this.onPageChanged,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return CarouselSlider.builder(
//       itemCount: imageUrls.length,
//       itemBuilder: (context, index, realIndex) {
//         final imageUrl = imageUrls[index];
//         return Stack(
//
//           children: [
//             Container(
//               child: Stack(
//                 children: [
//                   CachedNetworkImage(
//                     imageUrl: imageUrl,
//                     fit: BoxFit.cover,
//                     width: double.infinity,
//                     height: double.infinity,
//                     placeholder: (context, url) => Center(child: CupertinoActivityIndicator()),
//                     errorWidget: (context, url, error) => Icon(Icons.error),
//                   ),
//                   ShaderMask(
//                     shaderCallback: (rect) {
//                       return LinearGradient(
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                         colors: [
//                           Colors.transparent,
//                           Colors.white.withOpacity(0.9), // Adjust the opacity as needed
//                         ],
//                         stops: [0.7, 0.5], // Adjust the stops to control the gradient's effect
//                       ).createShader(rect);
//                     },
//                     blendMode: BlendMode.modulate,
//                     child: Container(
//                       width: double.infinity,
//                       height: double.infinity,
//                       color: Colors.black.withOpacity(0.3), // This is necessary to apply the shader effect
//                     ),
//                   ),
//                 ],
//               ),
//             )
//
//
//
//
//           ],
//         );
//       },
//       carouselController: carouselController,
//
//       options: CarouselOptions(
//         onPageChanged: (index, reason) {
//           onPageChanged(index); // Add this line
//         },
//         viewportFraction: 1,
//         enableInfiniteScroll: false,
//         autoPlayInterval: const Duration(seconds: 10),
//         autoPlay: true,
//         autoPlayAnimationDuration: const Duration(milliseconds: 2),
//         pauseAutoPlayOnTouch: true,
//         enlargeCenterPage: false,
//         scrollPhysics: const PageScrollPhysics(),
//         pageSnapping: false,
//       ),
//     );
//   }
// }
//
//
// class DotsIndicatorWidget extends StatelessWidget {
//   final List<String> imageUrls;
//   final int index;
//
//   DotsIndicatorWidget(this.imageUrls, this.index);
//
//   @override
//   Widget build(BuildContext context) {
//     return DotsIndicator(
//       dotsCount:  imageUrls.length > 0 ? imageUrls.length : 1,
//       position: index < imageUrls.length ? index.toDouble() : 0.0,
//       // Update this line
//       decorator: DotsDecorator(
//         activeSize: Size(6.0, 4.0),  // Tab-like size
//         activeColor: Colors.white,
//         activeShape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(5.0),
//           // side: BorderSide(color: Colors.black, width: 0.5),
//         ),
//         color: Colors.grey,
//
//         size: const Size.square(4),// Inactive dot color
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(5.0),
//           // side: BorderSide(color: Colors.black, width: 0.5),
//         ),
//         spacing: EdgeInsets.all(3)
//
//       ),
//     );
//   }
// }
