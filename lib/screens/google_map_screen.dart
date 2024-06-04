import 'dart:async';
import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_map_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_map_event.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_map_state.dart';
import 'package:winpark/blocks/location/location_services_bloc.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/blocks/map_switch_block/map_switch_block.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/models/booking_model.dart' as book;
import 'package:winpark/models/getparkingslist_model.dart';
import 'package:winpark/models/map_item.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import '../blocks/getorgdetails/remote_getorgdetails_event.dart';
import '../blocks/getorgdetails/remote_getorgdetails_state.dart';
import '../blocks/parkingspace/remote_parkingspace_event.dart';
import '../widgets/screen_widgets/screen_parkingspace_tile.dart';

class MapScreen extends StatefulWidget {
  final List<book.Organization>? org;
  const MapScreen({
    Key? key,
    this.org,
  }) : super(key: key);

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late ScaffoldMessengerState _scaffoldMessengerState;
  late Timer _timer;
  bool _isButtonDisabled = false;
  bool isAlertboxOpened = false;
  GoogleMapController? mapController;
  final CarouselController _controller = CarouselController();
  int _selectedIndex = 0;
  Set<Marker> _markers = {};
  List<MapItem> _places = [];
  List<String?> orgIdList = [];
  int _currentCarouselIndex = 0;
  bool _isCarouselVisible = false;
  LatLng? _currentLocation;
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};

  @override
  void initState() {
    super.initState();
    context.read<LocationServiceBloc>().add(GetLocation());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scaffoldMessengerState = ScaffoldMessenger.of(context);
  }

  void _onItemTapped(int index, String latitude, String longitude) {
    setState(() {
      _selectedIndex = index;
      _isCarouselVisible = false;
    });

    String placeType;
    switch (index) {
      case 0:
        placeType = AppLocalizations.of(context)!.cusData;
        break;
      case 1:
        placeType = AppLocalizations.of(context)!.atm;
        break;
      case 2:
        placeType = AppLocalizations.of(context)!.chargingStation;
        break;
      case 3:
        placeType = AppLocalizations.of(context)!.gasStation;
        break;
      default:
        placeType = AppLocalizations.of(context)!.cusData;
    }

    if (index != 0) {
      getPlacesFromAPI(placeType, latitude, longitude);
    }
  }

  void _getPolyline(double latitude, double longitude, double destLatitude,
      double destLongitude) async {
    List<LatLng> polylineCoordinates = [];

    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      mapApiKey,
      PointLatLng(latitude, longitude),
      PointLatLng(destLatitude, destLongitude),
      travelMode: TravelMode.driving,
    );
    if (result.points.isNotEmpty) {
      result.points.forEach((PointLatLng point) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      });
    } else {
      print(result.errorMessage);
    }
    _addPolyLine(polylineCoordinates);
  }

  _addPolyLine(List<LatLng> polylineCoordinates) {
    PolylineId id = PolylineId("poly");
    Polyline polyline = Polyline(
      polylineId: id,
      color: Colors.blue,
      points: polylineCoordinates,
      width: 8,
    );
    polylines[id] = polyline;
    setState(() {});
  }

  Future<void> getPlacesFromAPI(
      String type, String latitude, String longitude) async {
    String url =
        "https://maps.googleapis.com/maps/api/place/nearbysearch/json?location=$latitude,$longitude&rankby=distance&type=$type&key=$mapApiKey";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      List<dynamic> results = data['results'];

      Set<Marker> newMarkers = results.map((result) {
        return Marker(
          markerId: MarkerId(result['place_id']),
          position: LatLng(result['geometry']['location']['lat'],
              result['geometry']['location']['lng']),
          infoWindow: InfoWindow(
            title: result['name'],
            snippet: result['vicinity'],
          ),
          onTap: () {
            setState(() {
              _isCarouselVisible = true;
              _currentCarouselIndex =
                  _places.indexWhere((place) => place.id == result['place_id']);
            });
          },
        );
      }).toSet();

      setState(() {
        _markers = newMarkers;
        _places = results.map((result) => MapItem.fromPlace(result)).toList();
      });

      if (mapController != null && _places.isNotEmpty) {
        mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(
          _places[0].latitude,
          _places[0].longitude,
        )));
      }

      _addCurrentLocationMarker();
    } else {
      // If the server returns an error response, throw an exception
      throw Exception(AppLocalizations.of(context)!.placeFail);
    }
  }

  Set<Marker> mapOrganizationsToMarkers(List<ParkingsList> organizations) {
    List<MapItem> items = organizations
        .where((org) => org.latitude != null && org.longitude != null)
        .map((org) => MapItem.fromOrganization(org))
        .toList();

    Set<Marker> markers = items.map((item) {
      return Marker(
        markerId: MarkerId(item.id),
        position: LatLng(item.latitude, item.longitude),
        infoWindow: InfoWindow(
          title: item.name,
          snippet: item.location,
        ),
        onTap: () {
          setState(() {
            _isCarouselVisible = true;
            if (_controller != null) {
              _controller.animateToPage(items.indexOf(item));
            }
            _currentCarouselIndex =
                _places.indexWhere((place) => place.id == item.id);
          });
        },
      );
    }).toSet();

    setState(() {
      _markers = markers;
      _places = items;
    });

    if (mapController != null && items.isNotEmpty) {
      mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(
        items[0].latitude,
        items[0].longitude,
      )));
    }

    _addCurrentLocationMarker();

    return markers;
  }

  void _addCurrentLocationMarker() {
    if (_currentLocation != null) {
      _markers.add(Marker(
        markerId: const MarkerId('current_location'),
        position: _currentLocation!,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: InfoWindow(
          // title: AppLocalizations.of(context)!.youAreHere,
          title: "You are here",
        ),
      ));
      setState(() {});
    }
  }

  void _onCarouselItemChanged(int index) {
    setState(() {
      _currentCarouselIndex = index;
    });
    var place = _places[index];
    mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(
      place.latitude,
      place.longitude,
    )));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationServiceBloc, LocationServiceState>(
      builder: (context, state) {
        return MultiBlocListener(
          listeners: [
            BlocListener<LocationServiceBloc, LocationServiceState>(
                listener: (context, state) {
              if (state is LocationLoaded) {
                _currentLocation = LatLng(state.latitude!, state.longitude!);
                context.read<RemoteGetParkingsListMapBloc>().add(
                    GetParkingsListMap(state.latitude.toString(),
                        state.longitude.toString(), 'map'));
                context.read<RemoteParkingspacesBloc>().add(GetParkingspaces(
                    state.latitude.toString(), state.longitude.toString()));
              }
            }),
            BlocListener<RemoteGetParkingsListMapBloc,
                    RemoteGetParkingsListMapState>(
                listener: (context, parkingSpaceState) {
              if (parkingSpaceState is RemoteGetParkingsListMapDone) {
                bool done = false;
                while (mapController != null && !done) {
                  done = true;
                  mapOrganizationsToMarkers(parkingSpaceState
                      .getParkingsListApiResponse!.parkingSpaces);
                }
                context.read<RemoteGetOrgDetailsBloc>().add(getOrgDetails());
              }
            }),
            BlocListener<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
              listener: (context, parkState) {
                if (parkState is RemoteGetOrgDetailsDone) {
                  parkState
                      .getOrgDetailsApiResponse?.orgDetails.firstOrNull?.orgid;
                  print(
                      'parkState-----${parkState.getOrgDetailsApiResponse?.orgDetails.firstOrNull?.orgid}');
                  var orgId = parkState
                      .getOrgDetailsApiResponse?.orgDetails.firstOrNull?.orgid;
                  if (orgId != null) {
                    orgIdList.add(orgId);
                    print(
                        'orgIdList: $orgIdList'); // This will print the list with the added orgid
                  }
                }
              },
            )
          ],
          child: Scaffold(
            body: (state is LocationLoaded)
                ? Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isCarouselVisible = false;
                          });
                        },
                        child: GoogleMap(
                          onMapCreated: (GoogleMapController controller) {
                            mapController = controller;
                          },
                          polylines: Set<Polyline>.of(polylines.values),
                          initialCameraPosition: CameraPosition(
                            target: LatLng(
                              state.latitude!,
                              state.longitude!,
                            ),
                            zoom: 14.0,
                          ),
                          markers: _markers,
                        ),
                      ),
                      // BlocBuilder<MapSwitchBloc, bool>(
                      //   builder: (context, isMapVisible) {
                      //     return Positioned(
                      //       top: 40,
                      //       right: 4,
                      //       child: Row(
                      //         children: [
                      //            Text(AppLocalizations.of(context)!.list),
                      //           SwitchExample(
                      //             defaultValue: isMapVisible,
                      //             onChanged: (value) {
                      //               context
                      //                   .read<MapSwitchBloc>()
                      //                   .add(SwitchEvent.Toggle);
                      //             },
                      //           )
                      //         ],
                      //       ),
                      //     );
                      //   },
                      // ),

                      if (_isCarouselVisible && _places.isNotEmpty)
                        Positioned(
                          bottom: 16,
                          left: 16,
                          right: 16,
                          child: CarouselSlider.builder(
                            carouselController: _controller,
                            options: CarouselOptions(
                              initialPage: _currentCarouselIndex,
                              height: 150,
                              viewportFraction: 1.0,
                              enlargeCenterPage: true,
                              onPageChanged: (index, reason) {
                                _onCarouselItemChanged(index);
                              },
                            ),
                            itemCount: _places.length,
                            itemBuilder: (context, index, realIndex) {
                              print("######places#####${_places.length}####");
                              print(index);
                              var place = _places[index];

                              return SizedBox(
                                width: MediaQuery.of(context).size.width - 32,
                                child: Card(
                                  child: Row(
                                    children: [
                                      if (place.image
                                          .isNotEmpty) // Only show if image URL is available
                                        Container(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.4, // Adjust as needed
                                          height: double.infinity,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(12),
                                                    bottomLeft:
                                                        Radius.circular(12)),
                                            image: DecorationImage(
                                              image: NetworkImage(place.image),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 8),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            top: 4.0),
                                                    child: Container(
                                                      padding: EdgeInsets.only(
                                                          left: 2.0,
                                                          right: 1.0),
                                                      color: deeporange,
                                                    ),
                                                  ),
                                                  // Visibility(
                                                  //   visible: widget.org![index]!
                                                  //           .displaytag !=
                                                  //       'Public',
                                                  //   child: Padding(
                                                  //     padding:
                                                  //         const EdgeInsets.only(
                                                  //             top: 4.0),
                                                  //     child: Image.asset(
                                                  //       'assets/images/bookmark-2.png',
                                                  //       width:
                                                  //           20, // Customize image width as needed
                                                  //       height:
                                                  //           20, // Customize image height as needed
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                ],
                                              ),
                                              Text(
                                                softWrap: true,
                                                maxLines: 2,
                                                place.name,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  color: Theme.of(context)
                                                      .highlightColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                place.location,
                                                style: TextStyle(fontSize: 14),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                softWrap: true,
                                                maxLines: 2,
                                                place.distance,
                                                style: const TextStyle(
                                                    fontSize: 12),
                                              ),
                                              const SizedBox(height: 4),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Column(
                                        children: [
                                          IconButton(
                                            icon: Icon(
                                              Icons.directions,
                                              color: booking_greenlight,
                                            ),
                                            onPressed: () {
                                              // Handle route button press
                                              _getPolyline(
                                                  _currentLocation!.latitude,
                                                  _currentLocation!.longitude,
                                                  place.latitude,
                                                  place.longitude);
                                            },
                                          ),
                                          Spacer(), // Add a spacer to push the book now button to the bottom
                                          if (place.availability > 0)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 4.0),
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  foregroundColor: Colors.white,
                                                  backgroundColor:
                                                      booking_green, // Button text color
                                                  padding: EdgeInsets.only(
                                                      left: 5.0, right: 5.0),
                                                ),
                                                onPressed: () {
                                                  if (_isButtonDisabled) {
                                                    setState(() {
                                                      _isButtonDisabled = true;
                                                    });
                                                  }
                                                  final parkingSpace = place;
                                                  if (parkingSpace
                                                          .availability !=
                                                      0) {
                                                    if (orgIdList.contains(
                                                        widget
                                                            .org?[index].id)) {
                                                      context.pushNamed(
                                                          RouterPath
                                                              .bookingPage,
                                                          queryParameters: {
                                                            "parkingSpaceId":
                                                                place.id,
                                                            "parkingSpaceName":
                                                                place.name,
                                                            "vehicleType": place
                                                                .vehicleType
                                                          });
                                                    } else {
                                                      context.pushNamed(
                                                          RouterPath
                                                              .orgDetails);
                                                      WidgetsBinding.instance
                                                          ?.addPostFrameCallback(
                                                              (_) {
                                                        bookingdialogBox(
                                                            context,
                                                            AppLocalizations.of(
                                                                    context)!
                                                                .onlyforEmployee);
                                                      });
                                                    }
                                                  } else {
                                                    showBottomDialog(
                                                        context,
                                                        AppLocalizations.of(
                                                                context)!
                                                            .noParkAv);
                                                  }
                                                },
                                                child: Text(AppLocalizations.of(
                                                        context)!
                                                    .bookNow),
                                              ),
                                            ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  )
                : const Center(child: CircularProgressIndicator()),
            bottomNavigationBar: BlocBuilder<RemoteGetParkingsListMapBloc,
                RemoteGetParkingsListMapState>(
              builder: (context, parkingSpaceState) {
                if (parkingSpaceState is RemoteGetParkingsListMapDone) {
                  return BottomNavigationBar(
                    items: <BottomNavigationBarItem>[
                      BottomNavigationBarItem(
                          icon: Image.asset(
                            'assets/images/elvicto_logo_white.png',
                            color: _selectedIndex == 0
                                ? Colors.white
                                : Colors.black87,
                            width: 22.5,
                            height: 22.5,
                          ),
                          label: AppLocalizations.of(context)!.parkingspaces,
                          backgroundColor: booking_green),
                      BottomNavigationBarItem(
                          icon: const Icon(Icons.local_atm),
                          label: AppLocalizations.of(context)!.atm,
                          backgroundColor: booking_green),
                      BottomNavigationBarItem(
                          icon: const Icon(Icons.electric_car),
                          label: AppLocalizations.of(context)!.evCharge,
                          backgroundColor: booking_green),
                      BottomNavigationBarItem(
                          icon: const Icon(Icons.local_gas_station),
                          label: AppLocalizations.of(context)!.fuelStation,
                          backgroundColor: booking_green),
                    ],
                    currentIndex: _selectedIndex,
                    selectedItemColor: Colors.white,
                    unselectedItemColor:
                        booking_grey500, // Color for unselected items
                    onTap: (type) {
                      if (type == 0) {
                        mapOrganizationsToMarkers(parkingSpaceState
                            .getParkingsListApiResponse!.parkingSpaces);
                      }
                      _onItemTapped(type, state.latitude.toString(),
                          state.longitude.toString());
                    },
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
          ),
        );
      },
    );
  }

  void showBottomDialog(BuildContext context, message) {
    setState(() {
      isAlertboxOpened = true;
    });
    final snackBar = SnackBar(
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: Theme.of(context).dialogBackgroundColor,
                fontSize: 13,
              ),
              textAlign: TextAlign.start,
            ),
          ),
          TextButton(
            onPressed: () {
              _scaffoldMessengerState.hideCurrentSnackBar();
              setState(() {
                _isButtonDisabled = false;
                isAlertboxOpened = false;
              });
            },
            child: Text(
              AppLocalizations.of(context)!.close,
              style: TextStyle(color: green_light, fontSize: 12),
            ),
          ),
        ],
      ),
      backgroundColor: booking_grey500,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      margin: EdgeInsets.only(left: 6, right: 6),
    );

    _scaffoldMessengerState.showSnackBar(snackBar);

    // Set a timer to hide the SnackBar after a specified duration
    _timer = Timer(Duration(seconds: 3), () {
      _scaffoldMessengerState.hideCurrentSnackBar();
      setState(() {
        _isButtonDisabled = false;
        isAlertboxOpened = false;
      });
    });
  }

  void bookingdialogBox(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Theme.of(context).primaryColorDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            decoration:
                BoxDecoration(color: Theme.of(context).dialogBackgroundColor),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      top: 20.0, left: 20, right: 20, bottom: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Text(
                          message,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                              color: booking_grey500,
                              fontFamily: 'Segoe UI',
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                          maxLines: 3, // Set the maximum number of lines
                          softWrap: true, // Allow text to wrap
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Add space between text and button
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Close the dialog
                      },
                      child: Text(
                        AppLocalizations.of(context)!.ok,
                        textAlign: TextAlign.end,
                        style: TextStyle(color: booking_green),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
