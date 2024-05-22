import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:winpark/blocks/location/location_services_bloc.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/blocks/map_switch_block/map_switch_block.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_state.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/models/booking_model.dart';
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
        placeType =AppLocalizations.of(context)!.
        cusData;
        break;
      case 1:
        placeType = AppLocalizations.of(context)!.
        atm;
        break;
      case 2:
        placeType = AppLocalizations.of(context)!.
        chargingStation;
        break;
      case 3:
        placeType = AppLocalizations.of(context)!.
        gasStation;
        break;
      default:
        placeType =AppLocalizations.of(context)!.
        cusData;
    }

    getPlacesFromAPI(placeType, latitude, longitude);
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
      });
    } else {
      // If the server returns an error response, throw an exception
      throw Exception(placeFail);
    }
  }

  Set<Marker> mapOrganizationsToMarkers(List<Organization> organizations) {
    return organizations
        .where((org) => org.latitude != null && org.longitude != null)
        .map((org) => Marker(
              markerId: MarkerId(org.id),
              position: LatLng(org.latitude!, org.longitude!),
              infoWindow: InfoWindow(
                title: org.orgname,
                snippet: org.location,
              ),
            ))
        .toSet();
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
                context.read<RemoteParkingspacesBloc>().add(GetParkingspaces(
                    state.latitude.toString(), state.longitude.toString()));
              }
            }),
            BlocListener<RemoteParkingspacesBloc, RemoteParkingspaceState>(
                listener: (context, parkingSpaceState) {
              if (parkingSpaceState is RemoteParkingspaceDone) {
                setState(() {
                  _markers = mapOrganizationsToMarkers(
                      parkingSpaceState.parkingspaces!.organizations);
                });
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
                      )
                    ],
                  )
                : const Center(child: CircularProgressIndicator()),
            bottomNavigationBar:
                BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
              builder: (context, parkingSpaceState) {
                if (parkingSpaceState is RemoteParkingspaceDone) {
                  return BottomNavigationBar(
                    items:  <BottomNavigationBarItem>[
                      BottomNavigationBarItem(
                        icon: Icon(Icons.data_usage),
                        label: AppLocalizations.of(context)!.
                        cusData,
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.local_atm),
                        label:AppLocalizations.of(context)!.
                        atm,
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.electric_car),
                        label: AppLocalizations.of(context)!.
                        evCharge,
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.local_gas_station),
                        label: AppLocalizations.of(context)!.
                        fuelStation,
                      ),
                    ],
                    currentIndex: _selectedIndex,
                    selectedItemColor: Colors.blue,
                    onTap: (type) {
                      if (type == 0) {
                        setState(() {
                          _markers = mapOrganizationsToMarkers(
                              parkingSpaceState.parkingspaces!.organizations);
                        });

                        return;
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
