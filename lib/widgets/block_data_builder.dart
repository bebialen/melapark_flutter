import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkingslist_event.dart';
import 'package:winpark/blocks/location/location_services_bloc.dart';
import 'package:winpark/blocks/location/location_services_event.dart';
import 'package:winpark/blocks/location/location_services_state.dart';
import 'package:winpark/blocks/parkingspace/remote_parkingspace_event.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/permissions/location_permission/printCurrentLocation.dart';
import 'package:winpark/widgets/screen_widgets/screen_parkingspace_tile.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import '../blocks/getorgdetails/remote_getorgdetails_state.dart';
import '../blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import '../blocks/parkingspace/remote_parkingspace_bloc.dart';
import '../blocks/parkingspace/remote_parkingspace_state.dart';
import '../injection_container.dart';
import 'dummy_parkingspace_widget/dummy_parkingspace_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BlockDataBuilder extends StatefulWidget {
  const BlockDataBuilder({Key? key}) : super(key: key);

  @override
  _BlockDataBuilderState createState() => _BlockDataBuilderState();
}

class _BlockDataBuilderState extends State<BlockDataBuilder> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    context.read<LocationServiceBloc>().add(GetLocation());
    return BlocBuilder<LocationServiceBloc, LocationServiceState>(
      builder: (context, state) {
        if (state is LocationLoaded) {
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
                    return ParkingSpaceList(
                        organizations: state.parkingspaces?.organizations,
                        latitude: locationState.latitude.toString(),
                        longitude: locationState.longitude.toString());
                  },
                );
              }
              return const SizedBox();
            },
          );
        } else {
          return const CupertinoActivityIndicator();
        }
      },
    );
  }
}

class ParkingSpaceList extends StatelessWidget {
  final List<Organization>? organizations;
  final String latitude;
  final String longitude;

  const ParkingSpaceList({Key? key,
    this.organizations,
    required this.latitude,
    required this.longitude})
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
                  if (orgState is RemoteGetOrgDetailsDone &&
                      orgState.getOrgDetailsApiResponse != null &&
                      orgState.getOrgDetailsApiResponse!.orgDetails != null &&
                      orgState.getOrgDetailsApiResponse!.orgDetails.isNotEmpty &&
                      orgState.getOrgDetailsApiResponse!.orgDetails.first.id != null) {
                    navigateToInsideParkingSpaceScreen(
                      context,
                      index,
                      organization,
                      latitude,
                      longitude,
                    );
                  } else {
                    context.pushNamed(RouterPath.orgDetails);
                  }
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: ParkingspaceWidget(
                  parkingspace: organization,
                ),
              ),
            );
          },
        );
      },
    );
  }

  void navigateToInsideParkingSpaceScreen(BuildContext context, int index,
      Organization? organization, String lat, String lng) async {
    final token = await SharedPreferencesHelper.getLoginToken();

    final orgId = organizations?[index].id;
    if (context.mounted) {
      context
          .read<RemoteGetParkingsListBloc>()
          .add(GetParkingsList(token.toString(), lat, lng, orgId!));
      context.pushNamed(RouterPath.parkingsLists, extra: organization);
    }
  }
}
