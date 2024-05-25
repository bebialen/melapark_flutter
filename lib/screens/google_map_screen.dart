import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_map_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_map_event.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_map_state.dart';
import 'package:winpark/blocks/location/location_services_bloc.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/blocks/map_switch_block/map_switch_block.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/models/getparkingslist_model.dart';
import 'package:winpark/models/map_item.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController mapController;
  int _selectedIndex = 0;
  Set<Marker> _markers = {};
  List<MapItem> _places = [];
  int _currentCarouselIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<LocationServiceBloc>().add(GetLocation());
  }

  void _onItemTapped(int index, String latitude, String longitude) {
    setState(() {
      _selectedIndex = index;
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
        );
      }).toSet();

      setState(() {
        _markers = newMarkers;
        _places = results.map((result) => MapItem.fromPlace(result)).toList();
      });
    } else {
      // If the server returns an error response, throw an exception
      throw Exception(placeFail);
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
      );
    }).toSet();

    setState(() {
      _markers = markers;
      _places = items;
    });

    return markers;
  }

  void _onCarouselItemChanged(int index) {
    setState(() {
      _currentCarouselIndex = index;
    });
    var place = _places[index];
    mapController.animateCamera(CameraUpdate.newLatLng(LatLng(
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
                context.read<RemoteGetParkingsListMapBloc>().add(
                    GetParkingsListMap(state.latitude.toString(),
                        state.longitude.toString(), 'map'));
              }
            }),
            BlocListener<RemoteGetParkingsListMapBloc,
                    RemoteGetParkingsListMapState>(
                listener: (context, parkingSpaceState) {
              if (parkingSpaceState is RemoteGetParkingsListMapDone) {
                mapOrganizationsToMarkers(parkingSpaceState
                    .getParkingsListApiResponse!.parkingSpaces);
              }
            })
          ],
          child: Scaffold(
            body: (state is LocationLoaded)
                ? Stack(
                    children: [
                      GoogleMap(
                        onMapCreated: (GoogleMapController controller) {
                          mapController = controller;
                        },
                        initialCameraPosition: CameraPosition(
                          target: LatLng(
                            state.latitude!,
                            state.longitude!,
                          ),
                          zoom: 14.0,
                        ),
                        markers: _markers,
                      ),
                      BlocBuilder<MapSwitchBloc, bool>(
                        builder: (context, isMapVisible) {
                          return Positioned(
                            top: 40,
                            right: 4,
                            child: Row(
                              children: [
                                const Text(list),
                                SwitchExample(
                                  defaultValue: isMapVisible,
                                  onChanged: (value) {
                                    context
                                        .read<MapSwitchBloc>()
                                        .add(SwitchEvent.Toggle);
                                  },
                                )
                              ],
                            ),
                          );
                        },
                      ),
                      if (_places.isNotEmpty)
                        Positioned(
                          bottom: 20,
                          left: 0,
                          right: 0,
                          child: CarouselSlider.builder(
                            options: CarouselOptions(
                              height: 150,
                              viewportFraction: 0.8,
                              enlargeCenterPage: true,
                              onPageChanged: (index, reason) {
                                _onCarouselItemChanged(index);
                              },
                            ),
                            itemCount: _places.length,
                            itemBuilder: (context, index, realIndex) {
                              var place = _places[index];
                              return Card(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(place.name,
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    Text(place.location,
                                        style: const TextStyle(fontSize: 14)),
                                  ],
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
                        icon: const Icon(Icons.data_usage),
                        label: AppLocalizations.of(context)!.cusData,
                      ),
                      BottomNavigationBarItem(
                        icon: const Icon(Icons.local_atm),
                        label: AppLocalizations.of(context)!.atm,
                      ),
                      BottomNavigationBarItem(
                        icon: const Icon(Icons.electric_car),
                        label: AppLocalizations.of(context)!.evCharge,
                      ),
                      BottomNavigationBarItem(
                        icon: const Icon(Icons.local_gas_station),
                        label: AppLocalizations.of(context)!.fuelStation,
                      ),
                    ],
                    currentIndex: _selectedIndex,
                    selectedItemColor: Colors.blue,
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
}
