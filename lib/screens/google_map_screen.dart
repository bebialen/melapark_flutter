import 'dart:async';
import 'dart:ui' as ui;
import 'dart:convert';
import 'package:carousel_slider_plus/carousel_controller.dart';
import 'package:carousel_slider_plus/carousel_options.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkinglist_map_bloc.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkingslist_map_event.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkingslist_map_state.dart';
import 'package:parkochi/blocks/location/location_services_bloc.dart';
import 'package:parkochi/blocks/location/location_services_state.dart';
import 'package:parkochi/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:parkochi/core/constants/Ui_Colors.dart';
import 'package:parkochi/core/constants/constants.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/models/booking_model.dart' as book;
import 'package:parkochi/models/getparkingslist_model.dart';
import 'package:parkochi/models/map_item.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import '../blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import '../blocks/getorgdetails/remote_getorgdetails_event.dart';
import '../blocks/getorgdetails/remote_getorgdetails_state.dart';
import '../blocks/location/location_services_event.dart';
import '../blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../widgets/search_location_widget.dart';

enum PlaceType {
  CustomData,
  ATM,
  ChargingStation,
  GasStation,
}

String getPlaceTypeString(PlaceType placeType) {
  switch (placeType) {
    case PlaceType.CustomData:
      return "custom_data";
    case PlaceType.ATM:
      return "atm";
    case PlaceType.ChargingStation:
      return "charging_station";
    case PlaceType.GasStation:
      return "gas_station";
    default:
      return "custom_data"; // Default value if enum is not recognized
  }
}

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
  CarouselController carouselController = CarouselController();

  late ScaffoldMessengerState _scaffoldMessengerState;
  late Timer _timer;
  bool _isButtonDisabled = false;
  bool isAlertboxOpened = false;
  GoogleMapController? mapController;
  CarouselSliderController controller = CarouselSliderController();
  int _selectedIndex = 0;
  Set<Marker> _markers = {};
  List<MapItem> _places = [];
  List<String?> orgIdList = [];
  List<Map<String, dynamic>> orgDetailsList = [];
  List<String> orgIdsWithStatusOne = [];
  int _currentCarouselIndex = 0;
  bool _isCarouselVisible = false;
  LatLng? _currentLocation;
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polylines = {};
  Timer? _refreshTimer;
  var placeTypeText;
  var itemlatitude;
  var itemlongitude;
  var itemid;
  bool firstLoad=true;
  bool search=false;
  bool itemchange=false;

  @override
  void initState() {
    super.initState();
    _startRefreshTimer();
     context.read<LocationServiceBloc>().add(EnableLocationService());
    setState(() {
      _isCarouselVisible = true;
      _currentCarouselIndex = 0;
    });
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

  void _refreshParkingsList()  {
      firstLoad=false;
      if(_currentLocation != null){
        context.read<RemoteGetParkingsListMapBloc>().add(GetParkingsListMap(_currentLocation!.latitude.toString(), _currentLocation!.longitude.toString(), 'map'));
      }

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

    PlaceType placeType;
    switch (index) {
      case 0:
        placeType = PlaceType.CustomData;
        break;
      case 1:
        placeType = PlaceType.ATM;
        break;
      case 2:
        placeType = PlaceType.ChargingStation;
        break;
      case 3:
        placeType = PlaceType.GasStation;
        break;
      default:
        placeType = PlaceType.CustomData;
    }

    if (index != 0) {
      _stopRefreshTimer();
      placeTypeText=1;
      getPlacesFromAPI(placeType, latitude, longitude);
    }else{
      _startRefreshTimer();
      itemchange=false;
      search=false;
      setState(() {
        _isCarouselVisible = true;
        _currentCarouselIndex = 0;
      });
      placeTypeText=0;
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

  Future<BitmapDescriptor> getBitmapDescriptorFromIconData(
      IconData iconData, Color color) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = color;
    const double iconSize = 48.0;

    final TextPainter textPainter =
    TextPainter(textDirection: TextDirection.ltr);
    textPainter.text = TextSpan(
      text: String.fromCharCode(iconData.codePoint),
      style: TextStyle(
        letterSpacing: 0.0,
        fontSize: iconSize,
        fontFamily: iconData.fontFamily,
        package: iconData.fontPackage,
        color: color,
      ),
    );
    textPainter.layout();
    textPainter.paint(canvas, const Offset(0.0, 0.0));

    final img = await pictureRecorder
        .endRecording()
        .toImage(iconSize.toInt(), iconSize.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  IconData getIcon(PlaceType type) {
    switch (type) {
      case PlaceType.ATM:
        return Icons.local_atm;
      case PlaceType.CustomData:
        return Icons.local_atm;
      case PlaceType.ChargingStation:
        return Icons.electric_car;
      case PlaceType.GasStation:
        return Icons.local_gas_station;
    }
  }

  Future<void> getPlacesFromAPI(PlaceType type, String latitude, String longitude) async {
    String url =
        "https://maps.googleapis.com/maps/api/place/nearbysearch/json?location=$latitude,$longitude&rankby=distance&type=${getPlaceTypeString(type)}&key=$mapApiKey";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      List<dynamic> results = data['results'];
      print("the results are $results");

      // Create the icon once
      var icon = await getBitmapDescriptorFromIconData(
          Icon(getIcon(type), size: 300).icon ?? getIcon(type), Colors.blue);

      // Create a list of future markers
      List<Future<Marker>> markerFutures = results.map((result) async {
        return Marker(
          markerId: MarkerId(result['place_id']),
          position: LatLng(result['geometry']['location']['lat'], result['geometry']['location']['lng']),
          infoWindow: InfoWindow(
            title: result['name'],
            snippet: result['vicinity'],
          ),
          icon: icon,
          onTap: () {
            // Handle the marker tap to update carousel
            setState(() {
              _isCarouselVisible = true;
              _currentCarouselIndex = _places.indexWhere((place) => place.id == result['place_id']);
              print("the current carousel index is $_currentCarouselIndex");

              // Animate the carousel when a marker is tapped
              WidgetsBinding.instance.addPostFrameCallback((_) {
                controller.animateToPage(
                  _places.indexWhere((place) => place.id == result['place_id']),
                  duration: Duration(milliseconds: 100),
                  curve: Curves.easeInOut,
                );
              });
            });
          },
        );
      }).toList();

      // Wait for all markers to be created
      Set<Marker> markers = Set.from(await Future.wait(markerFutures));

      // Update the markers and places state once
      setState(() {
        _markers = markers;
        _places = results.map((result) => MapItem.fromPlace(result)).toList();
      });

      // Handle camera animation and info window based on conditions
      if (mapController != null && _places.isNotEmpty) {
        LatLng cameraTarget;
        String markerIdToShow = _places[0].id;

        if (itemchange) {
          cameraTarget = LatLng(itemlatitude, itemlongitude);
          markerIdToShow = itemid;
        } else if (search) {
          cameraTarget = LatLng(_places[0].latitude, _places[0].longitude);
          search = false;
          _startRefreshTimer();
        } else {
          cameraTarget = LatLng(_places[0].latitude, _places[0].longitude);
        }

        // Animate the camera to the selected location
        await mapController?.animateCamera(CameraUpdate.newLatLng(cameraTarget));
        Future.delayed(Duration(milliseconds: 100), () {
          mapController?.showMarkerInfoWindow(MarkerId(markerIdToShow));
        });
      }

      // Optionally add the current location marker
      _addCurrentLocationMarker();
    } else {
      throw Exception(AppLocalizations.of(context)!.placeFail);
    }
  }



  void _addCurrentLocationMarker() async {
    if (_currentLocation != null) {
      final markerIcon = await _createCurrentLocationMarkerBitmap();
      setState(() {
        _markers.add(Marker(
          markerId: const MarkerId('current_location'),
          position: _currentLocation!,
          icon: markerIcon,
          infoWindow: InfoWindow(
            title: AppLocalizations.of(context)!.youAreHere,
          ),
        ));
      });
    }
  }

  Future<Set<Marker>> mapOrganizationsToMarkers(
      //here
      List<ParkingsList> organizations) async {
    List<MapItem> items = organizations
        .where((org) => org.latitude != null && org.longitude != null)
        .map((org) => MapItem.fromOrganization(org))
        .toList();

    List<Future<Marker>> markerFutures = items.map((item) async {
      final markerIcon = await _createCustomMarkerBitmap(item.availability);
      return Marker(
        markerId: MarkerId(item.id),
        position: LatLng(item.latitude, item.longitude),
        icon: markerIcon,
        infoWindow: InfoWindow(
          title: item.name,
          snippet: item.location,
        ),
        onTap: () {
          Marker existingMarker = _markers
              .firstWhere((marker) => marker.markerId == MarkerId(item.id));
          existingMarker = existingMarker.copyWith(
            infoWindowParam: InfoWindow(
              title: item.name,
              snippet: '${item.location}\nAvailability: ${item.availability}',
            ),
          );
          setState(() {
            _markers.remove(existingMarker);
            _markers.add(existingMarker);
            _isCarouselVisible = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              controller.animateToPage(
                (items.indexOf(item)),
                duration: Duration(milliseconds: 100),
                curve: Curves.easeInOut,
              );
            });
            _currentCarouselIndex = _places.indexWhere((place) => place.id == item.id);
          });
        },
      );
    }).toList();

    Set<Marker> markers = Set.from(await Future.wait(markerFutures));
    setState(() {
      _markers = markers;
      _places = items;
    });

    if (mapController != null && items.isNotEmpty && itemchange==false && search == false) {
      await mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(items[0].latitude, items[0].longitude)));
      Future.delayed(Duration(milliseconds: 100), () {
        mapController?.showMarkerInfoWindow(MarkerId(items[0].id));
      });

    } else if(mapController != null && items.isNotEmpty && itemchange==true && search == false){
      await mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(itemlatitude, itemlongitude)));
      Future.delayed(Duration(milliseconds: 100), () {
        mapController?.showMarkerInfoWindow(MarkerId(itemid));
      });

    } else if (mapController != null && items.isNotEmpty && itemchange==false && search == true){
      await mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(items[0].latitude, items[0].longitude)));
      Future.delayed(Duration(milliseconds: 100), () {
        mapController?.showMarkerInfoWindow(MarkerId(items[0].id));
      });
      search=false;
      _startRefreshTimer();
    } else if (mapController != null && items.isNotEmpty && itemchange==true && search == true){
      await mapController?.animateCamera(CameraUpdate.newLatLng(LatLng(items[0].latitude, items[0].longitude)));
      Future.delayed(Duration(milliseconds: 100), () {
        mapController?.showMarkerInfoWindow(MarkerId(items[0].id));
        controller.animateToPage(items.indexOf(items[0]));
      });
      search=false;
      _startRefreshTimer();
    }
    _addCurrentLocationMarker();
    return markers;
  }

  Future<BitmapDescriptor> _createCustomMarkerBitmap(int parkingCount) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = booking_greenlight;
    final Paint borderPaint = Paint()
      ..color = Colors.white // Set the border color here
      ..style = PaintingStyle.fill
      ..strokeWidth = 4.0; // Set the border width here

    final double width = 100.0;
    final double height = 100.0;
    final double borderRadius = 16.0;
    final double pointerHeight = 16.0;
    final double pointerWidth = 16.0;

    // Draw the border rectangle with rounded corners
    RRect borderBubble = RRect.fromRectAndCorners(
      Rect.fromLTWH(0, 0, width, height - pointerHeight),
      topLeft: Radius.circular(borderRadius),
      topRight: Radius.circular(borderRadius),
      bottomLeft: Radius.circular(borderRadius),
      bottomRight: Radius.circular(borderRadius),
    );

    canvas.drawRRect(borderBubble, borderPaint);

    // Draw the filled rectangle with rounded corners
    RRect bubble = RRect.fromRectAndCorners(
      Rect.fromLTWH(
          borderPaint.strokeWidth / 2,
          borderPaint.strokeWidth / 2,
          width - borderPaint.strokeWidth,
          height - pointerHeight - borderPaint.strokeWidth / 2),
      topLeft: Radius.circular(borderRadius - borderPaint.strokeWidth / 2),
      topRight: Radius.circular(borderRadius - borderPaint.strokeWidth / 2),
      bottomLeft: Radius.circular(borderRadius - borderPaint.strokeWidth / 2),
      bottomRight: Radius.circular(borderRadius - borderPaint.strokeWidth / 2),
    );

    canvas.drawRRect(bubble, paint);

    // Draw the pointer at the bottom with border
    Path pointerBorder = Path()
      ..moveTo(width / 2 - pointerWidth / 2, height - pointerHeight)
      ..lineTo(width / 2, height)
      ..lineTo(width / 2 + pointerWidth / 2, height - pointerHeight)
      ..close();

    canvas.drawPath(pointerBorder, borderPaint);

    // Draw the pointer at the bottom
    Path pointer = Path()
      ..moveTo(width / 2 - (pointerWidth - borderPaint.strokeWidth) / 2,
          height - pointerHeight)
      ..lineTo(width / 2, height - borderPaint.strokeWidth / 2)
      ..lineTo(width / 2 + (pointerWidth - borderPaint.strokeWidth) / 2,
          height - pointerHeight)
      ..close();

    canvas.drawPath(pointer, paint);

    // Draw the parking count
    TextPainter painter = TextPainter(textDirection: TextDirection.ltr);
    painter.text = TextSpan(
      text: parkingCount.toString(),
      style: TextStyle(fontSize: 40.0, color: Colors.white),
    );

    painter.layout();
    painter.paint(
      canvas,
      Offset((width / 2) - (painter.width / 2),
          (height / 2) - (painter.height / 2) - pointerHeight / 2),
    );

    final img = await pictureRecorder
        .endRecording()
        .toImage(width.toInt(), height.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  Future<BitmapDescriptor> _createCurrentLocationMarkerBitmap() async {
    return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue);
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
    itemchange=true;
    setState(() {
      itemlatitude=place.latitude;
      itemlongitude=place.longitude;
      itemid=place.id;
    });

    mapController?.showMarkerInfoWindow(MarkerId(place.id));
  }

  @override
  Widget build(BuildContext context) {
    var currentLocale = Localizations.localeOf(context);  //Adjusted fontsize according to the language
    return BlocBuilder<LocationServiceBloc, LocationServiceState>(
      builder: (context, state) {
        return MultiBlocListener(
          listeners: [
            BlocListener<LocationServiceBloc, LocationServiceState>(
                listener: (context, state) {
                  if (state is LocationLoaded) {
                    _currentLocation = LatLng(state.latitude!, state.longitude!);
                    context.read<RemoteGetParkingsListMapBloc>().add(GetParkingsListMap(state.latitude.toString(), state.longitude.toString(), 'map'));
                    context.read<RemoteParkingspacesBloc>().add(GetParkingspaces(state.latitude.toString(), state.longitude.toString()));
                  }
                }),
            BlocListener<RemoteGetParkingsListMapBloc,
                RemoteGetParkingsListMapState>(
                listener: (context, parkingSpaceState) {
                  if (parkingSpaceState is RemoteGetParkingsListMapDone) {
                    bool done = false;
                    if(parkingSpaceState.getParkingsListApiResponse!.parkingSpaces.isEmpty){
                      Fluttertoast.showToast(
                          msg: AppLocalizations.of(context)!.noParkAv,
                          gravity: ToastGravity.CENTER,
                          backgroundColor: Theme.of(context).dialogBackgroundColor,
                          timeInSecForIosWeb: 3,
                          fontSize: 12,
                          textColor: Theme.of(context).primaryColorDark
                      );
                    }else{
                      while (mapController != null && !done) {
                        done = true;
                        mapOrganizationsToMarkers(parkingSpaceState.getParkingsListApiResponse!.parkingSpaces);
                      }
                      context.read<RemoteGetOrgDetailsBloc>().add(getOrgDetails());
                    }
                  }
                }),
            BlocListener<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
              listener: (context, parkState) {
                if (parkState is RemoteGetOrgDetailsDone) {
                  orgDetailsList =
                      parkState.getOrgDetailsApiResponse?.orgDetails
                          ?.map((orgDetail) => {
                        'orgid': orgDetail.orgid,
                        'status': orgDetail.status,
                      })
                          .toList() ??
                          [];
                  orgIdsWithStatusOne.addAll(orgDetailsList
                      .where((element) => element['status'] == 1)
                      .map((element) => element['orgid'] as String)
                      .toList());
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
                //         ],8
                //       ),
                //     );
                //   },
                // ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Visibility(
                            visible: placeTypeText!=1,
                            child: SearchButton(
                              onPlaceSelected: (lat, lng) async {
                                search=true;
                                itemchange=true;
                                _stopRefreshTimer();
                                setState(() {
                                  _currentLocation=LatLng(lat, lng);
                                });
                                context.read<RemoteGetParkingsListMapBloc>().add(GetParkingsListMap(lat.toString(),lng.toString(), 'map'));
                                context.read<RemoteParkingspacesBloc>().add(GetParkingspaces(state.latitude.toString(), state.longitude.toString()));
                              },
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: placeTypeText != 1 ? 8.0:0.0,),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white, // Background color
                                shape: BoxShape.circle, // Makes the button circular
                              ),
                              child: IconButton(
                                icon: Icon(Icons.my_location),
                                color: Colors.black87,
                                onPressed: _onLocationButtonPressed,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),





                if (_isCarouselVisible && _places.isNotEmpty)
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: CarouselSlider.builder(
                      controller: controller,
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
                                                child: Visibility(
                                                    visible: place
                                                        .displaytag !=
                                                        'Public' && place.displaytag.isNotEmpty,
                                                    child: Text(
                                                      place.displaytag,
                                                      style: TextStyle(
                                                          fontSize: 10,
                                                          fontStyle:
                                                          FontStyle
                                                              .italic),
                                                    )),
                                                padding: EdgeInsets.only(
                                                    left: 2.0,
                                                    right: 1.2),
                                                color: deeporange,
                                              ),
                                            ),
                                            Visibility(
                                              visible: place.displaytag !=
                                                  'Public' && place.displaytag.isNotEmpty,
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.only(
                                                    top: 4.0),
                                                child: Image.asset(
                                                  'assets/images/bookmark-2.png',
                                                  width:
                                                  20, // Customize image width as needed
                                                  height:
                                                  20, // Customize image height as needed
                                                ),
                                              ),
                                            ),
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
                                          style: TextStyle(fontSize: 13),maxLines: 3,softWrap: true,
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

                                    if (place.availability > 0 &&
                                        place.reservation != 0)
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
                                            if (place.availability != 0 && place.reservation != 0) {
                                              if (place.displaytag == 'Employee only') {
                                                if (_places != null && index >= 0 && index < _places.length) {
                                                  bool isInList = orgIdsWithStatusOne.contains(place.orgid);
                                                  if (isInList)
                                                  {
                                                    context.pushNamed(RouterPath.bookingPage,
                                                      queryParameters: {
                                                        "parkingSpaceId": place.id,
                                                        "parkingSpaceName": place.name,
                                                        "vehicleType": place.vehicleType,
                                                        "cancellation":place.cancellation
                                                      },
                                                    ).then(
                                                      (value) {
                                                        _startRefreshTimer();
                                                      },
                                                    );
                                                  } else {
                                                    context.pushReplacementNamed(RouterPath.orgDetails);
                                                    WidgetsBinding.instance?.addPostFrameCallback(
                                                            (_) {
                                                          bookingdialogBox(context, AppLocalizations.of(context)!.onlyforEmployee);
                                                        });
                                                  }
                                                }
                                              } else {
                                                _stopRefreshTimer();
                                                context.pushNamed(RouterPath.bookingPage,
                                                  queryParameters: {
                                                    "parkingSpaceId": place.id,
                                                    "parkingSpaceName": place.name,
                                                    "vehicleType": place.vehicleType,
                                                    "cancellation":place.cancellation
                                                  },
                                                ).then(
                                                  (value) {
                                                    _startRefreshTimer();
                                                  },
                                                );
                                              }
                                            } else {
                                              showBottomDialog(context, AppLocalizations.of(context)!.noParkAv);
                                            }
                                          },
                                          child: Text(
                                            AppLocalizations.of(context)!.bookNow,
                                            style:  TextStyle(fontFamily: "Monserrat-Regular",
                                              fontSize: currentLocale.languageCode == 'ta'
                                                  ? 13
                                                  : currentLocale.languageCode == 'ml'
                                                  ? 13
                                                  : currentLocale.languageCode == 'hi'
                                                  ? 13
                                                  : 14.0,
                                            ),
                                          ),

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
                          label: AppLocalizations.of(context)!.parking,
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
                        mapOrganizationsToMarkers(parkingSpaceState.getParkingsListApiResponse!.parkingSpaces);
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

  Future<void> _onLocationButtonPressed() async {

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    setState(() {
      _currentLocation=LatLng(position.latitude,position.longitude);
    });
    if (_currentLocation != null) {
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(_currentLocation!, 15.0,));

    }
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