import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:parkochi/blocks/getenterprisedetails/remote_geteneterprisedetails_state.dart';
import 'package:parkochi/blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkingslist_event.dart';
import 'package:parkochi/blocks/location/location_services_bloc.dart';
import 'package:parkochi/blocks/location/location_services_event.dart';
import 'package:parkochi/blocks/location/location_services_state.dart';
import 'package:parkochi/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:parkochi/core/constants/constants.dart';
import 'package:parkochi/core/constants/notificationconstants.dart';
import 'package:go_router/go_router.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/models/booking_model.dart';
import 'package:parkochi/permissions/location_permission/printCurrentLocation.dart';
import 'package:parkochi/widgets/screen_widgets/screen_parkingspace_tile.dart';
import 'package:parkochi/widgets/shared_pref_helper.dart';
import '../blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import '../blocks/getenterprisedetails/remote_getenterprisedetails_event.dart';
import '../blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import '../blocks/getorgdetails/remote_getorgdetails_state.dart';
import '../blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import '../blocks/parkingspace/remote_parkingspace_bloc.dart';
import '../blocks/parkingspace/remote_parkingspace_state.dart';
import '../core/constants/Ui_Colors.dart';
import '../core/constants/text_constants.dart';
import '../injection_container.dart';
import '../screens/google_map_screen.dart';
import 'dummy_parkingspace_widget/dummy_parkingspace_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BlockDataBuilder extends StatefulWidget {
  final bool showMap;
  const BlockDataBuilder({Key? key, required this.showMap}) : super(key: key);

  @override
  _BlockDataBuilderState createState() => _BlockDataBuilderState();
}

class _BlockDataBuilderState extends State<BlockDataBuilder> {
  bool _isRefreshing = false;
  bool _isLocation = false;
  @override
  void initState() {
    super.initState();
  }

  Future<void> _refreshData() async {

    setState(() {
      _isRefreshing = true;
    });
    // Dispatch events to reload data
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
    if(isLocationEnabled){
        bookingdialogBox(context, "Please wait..");
      context.read<LocationServiceBloc>().add(EnableLocationService());
    }

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });

    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }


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
                      child:  Text(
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

  @override
  Widget build(BuildContext context) {

    return RefreshIndicator(
      onRefresh: _refreshData,
      color: Theme.of(context).primaryColorDark, // Sets the progress indicator color
      backgroundColor: Colors.white,
      child: BlocBuilder<LocationServiceBloc, LocationServiceState>(
        builder: (context, state) {
          if (state is LocationLoaded) {
              _isLocation = true;

              print("location loaded with a value ${_isLocation.toString()}");

            return BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
              builder: (_, state) {
                if (state is RemoteParkingspaceLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is RemoteParkingspaceError) {
                  return IconButton(
                    icon: Icon(Icons.refresh),
                    onPressed: () {},
                  );
                }
                if (state is RemoteParkingspaceDone) {
                  return BlocBuilder<LocationServiceBloc, LocationServiceState>(
                    builder: (context, locationState) {

                      if(widget.showMap == true){
                        return MapScreen(org:state.parkingspaces!.organizations);
                      }else{
                        return ParkingSpaceList(
                            organizations: state.parkingspaces?.organizations,
                            latitude: locationState.latitude.toString(),
                            longitude: locationState.longitude.toString(), isLocation: _isLocation,);
                        
                      }

                    },
                  );
                }
                return const SizedBox();
              },
            );
          } if(state is LocationPermissionDenied || state is LocationServiceDisabled){
            _isLocation = false;
            print("location not  with a value ${_isLocation.toString()}");

            return BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
              builder: (_, state) {
                if (state is RemoteParkingspaceLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is RemoteParkingspaceError) {
                  return IconButton(
                    icon: Icon(Icons.refresh),
                    onPressed: () {},
                  );
                }
                if (state is RemoteParkingspaceDone) {
                  return BlocBuilder<LocationServiceBloc, LocationServiceState>(
                    builder: (context, locationState) {
                      if (widget.showMap == true) {

                        return MapScreen(org: state.parkingspaces!.organizations);
                      } else {
                        return ParkingSpaceList(
                            organizations: state.parkingspaces?.organizations,
                            latitude: locationState.latitude.toString(),
                            longitude: locationState.longitude.toString(), isLocation: _isLocation);
                      
                      }
                    },
                  );
                }
                return const SizedBox();
              }
                );
          }
          else {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          }
        },
      ),
    );
  }
}

class ParkingSpaceList extends StatelessWidget {
  final List<Organization>? organizations;
  final String latitude;
  final String longitude;
  final bool isLocation;

  const ParkingSpaceList(
      {Key? key,
      this.organizations,
      required this.latitude,
      required this.longitude, required this.isLocation})
      : super(key: key);


  @override
  Widget build(BuildContext context) {
    context.read<RemoteGetOrgDetailsBloc>().add(getOrgDetails());
    return BlocBuilder<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
      builder: (context, orgState) {
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: organizations?.length ?? 0,
          itemBuilder: (context, index) {
            final organization = organizations?[index];

            return InkWell(
              onTap: () {
                if (orgState is RemoteGetOrgDetailsDone) {
                  List<Map<String, dynamic>> orgDetailsList = orgState.getOrgDetailsApiResponse?.orgDetails?.map((orgDetail) => {'orgid': orgDetail.orgid, 'status': orgDetail.status,}).toList() ?? [];
                  List<String> orgIdsWithStatusOne = orgDetailsList.where((element) => element['status'] == 1).map((element) => element['orgid'] as String).toList();

                  if (organizations?[index].displaytag == 'Employee only') {
                    if (organizations != null && index >= 0 && index < organizations!.length) {
                      String? orgId = organizations?[index].id;
                      bool isInList = orgIdsWithStatusOne.contains(orgId);
                      if(isInList){
                        navigateToInsideParkingSpaceScreen(context, index, organization, latitude, longitude,isLocation);
                      }else{
                        context.pushNamed(RouterPath.orgDetails);
                        WidgetsBinding.instance?.addPostFrameCallback((_) {
                          bookingdialogBox(context, AppLocalizations.of(context)!.onlyforEmployee);
                        });
                      }
                    }
                  }else{
                        navigateToInsideParkingSpaceScreen(
                            context,
                            index,
                            organization,
                            latitude,
                            longitude,
                          isLocation
                          );
                  }

                  //*******************the below code is working***********************
                  // if (organizations?[index].displaytag == 'Employee only') {
                  //   print(orgState.getOrgDetailsApiResponse?.orgDetails.isNotEmpty);
                  //   if (orgState.getOrgDetailsApiResponse?.orgDetails.firstOrNull?.orgid == organizations?[index].id &&
                  //       orgState.getOrgDetailsApiResponse!.orgDetails.isNotEmpty && orgState.getOrgDetailsApiResponse?.orgDetails.first.status==1) {
                  //     print('im here in if');
                  //     navigateToInsideParkingSpaceScreen(
                  //       context,
                  //       index,
                  //       organization,
                  //       latitude,
                  //       longitude,
                  //     );
                  //   } else {
                  //     print('im here in else');
                  //     context.pushNamed(RouterPath.orgDetails);
                  //     WidgetsBinding.instance?.addPostFrameCallback((_) {
                  //       bookingdialogBox(context, AppLocalizations.of(context)!.onlyforEmployee);
                  //     });
                  //   }
                  // } else {
                  //   navigateToInsideParkingSpaceScreen(
                  //     context,
                  //     index,
                  //     organization,
                  //     latitude,
                  //     longitude,
                  //   );
                  // }
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: ParkingspaceWidget(
                  parkingspace: organization,
                  isLocation: isLocation,
                ),
              ),
            );
          },
        );
      },
    );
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
                      child:  Text(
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

  void navigateToInsideParkingSpaceScreen(BuildContext context, int index,
      Organization? organization, String lat, String lng, bool isLocation) async {
    final token = await SharedPreferencesHelper.getLoginToken();

    final orgId = organizations?[index].id;
    if (context.mounted) {
      context
          .read<RemoteGetParkingsListBloc>()
          .add(GetParkingsList(lat, lng, orgId!));
      context.pushNamed(RouterPath.parkingsLists, extra:{ 'organization': organization,
        'isLocation':isLocation} ,);
    }
  }
}
