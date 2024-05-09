import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/widgets/screen_widgets/screen_parkingspace_tile.dart';
import '../blocks/getparkingspaceDetails/remote_getparkingslist_state.dart';
import '../blocks/parkingspace/remote_parkingspace_bloc.dart';
import '../blocks/parkingspace/remote_parkingspace_state.dart';
import 'dummy_parkingspace_widget/dummy_parkingspace_screen.dart';

// class BlockDataBuilder extends StatelessWidget {
//   const BlockDataBuilder({
//     Key? key,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
//       builder: (_, state) {
//         if (state is RemoteParkingspaceLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (state is RemoteParkingspaceError) {
//           return const Center(child: Icon(Icons.refresh));
//         }
//         if (state is RemoteParkingspaceDone) {
//           return ParkingSpaceList(
//               organizations: state.parkingspaces?.organizations);
//         }
//         return const SizedBox();
//       },
//     );
//   }
// }
//
// class ParkingSpaceList extends StatelessWidget {
//   final List<Organization>? organizations;
//
//   const ParkingSpaceList({Key? key, this.organizations}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       padding: EdgeInsets.zero,
//       itemCount: organizations?.length ?? 0,
//       itemBuilder: (context, index) {
//         final organization = organizations?[index];
//
//         return InkWell(
//           onTap: () {
//             // Pass both the index and organization object to the function
//             navigateToInsideParkingSpaceScreen(context, index, organization);
//           },
//           child: ParkingspaceWidget(
//             parkingspace: organization,
//           ),
//         );
//       },
//     );
//   }
//
//   void navigateToInsideParkingSpaceScreen(
//       BuildContext context, int index, Organization? organization) {
//     if (organization != null) {
//       // Print the index and the values from the organization object
//       print('Index: $index');
//       print('Organization: ${organization.toString()}');
//
//       // Access the organization name (assuming it's a property of the Organization class)
//       final String orgname = organization.orgname ?? 'Unknown';
//       print('Organization Name: $orgname');
//
//       // Navigate to DummyParkingspaceScreen with the selected organization and organization name
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => DummyParkingspaceScreen(lat: organization.latitude,lng: organization.longitude,orgId: organization.id,token: tokenKey,),
//         ),
//       );
//       // context.pushNamed(RouterPath.parkingSpace,
//       //     extra: organization, queryParameters: {"orgName": orgname});
//     }
//   }
// }

class BlockDataBuilder extends StatelessWidget {
  const BlockDataBuilder({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteParkingspacesBloc, RemoteParkingspaceState>(
      builder: (_, state) {
        if (state is RemoteParkingspaceLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteParkingspaceError) {
          return const Center(child: Icon(Icons.refresh));
        }
        if (state is RemoteParkingspaceDone) {
          return ParkingSpaceList(
              organizations: state.parkingspaces?.organizations);
        }
        return const SizedBox();
      },
    );
  }
}

class ParkingSpaceList extends StatelessWidget {
  final List<Organization>? organizations;

  const ParkingSpaceList({Key? key, this.organizations}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: organizations?.length ?? 0,
      itemBuilder: (context, index) {
        final organization = organizations?[index];

        return InkWell(
          onTap: () {
            // Pass both the index and organization object to the function
            navigateToInsideParkingSpaceScreen(context, index, organization);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 15,right: 15),
            child: ParkingspaceWidget(
              parkingspace: organization,
            ),
          ),
        );
      },
    );
  }

  void navigateToInsideParkingSpaceScreen(
      BuildContext context, int index, Organization? organization) {
    if (organization != null) {
      // Print the index and the values from the organization object
      print('Index: $index');
      print('Organization: ${organization.toString()}');

      // Access the organization name (assuming it's a property of the Organization class)
      final String orgname = organization.orgname ?? 'Unknown';
      print('Organization Name: $orgname');
      final String orgID =organization.id ?? '';
      print('organisation id : ${orgID}');

      // Navigate to the editVehicle route using GoRouter
      context.pushNamed(RouterPath.parkingsLists, extra: organization);
    }
  }
}
