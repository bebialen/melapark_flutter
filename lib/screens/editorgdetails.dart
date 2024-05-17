import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_event.dart';

import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_state.dart';

import '../blocks/bookings/remote_bookings_bloc.dart';
import '../blocks/deleteorgdetails/remote_deleteorgdetails_state.dart';
import '../blocks/saveorgdetails/remote_saveorgdetails_state.dart';
import '../core/constants/Ui_Colors.dart';
import '../core/constants/text_constants.dart';
import '../injection_container.dart';
import '../widgets/screen_widgets/EditOrgDetailsWidget.dart';

class EditOrgDetailsPage extends StatelessWidget {
  const EditOrgDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        // create: (context) => RemoteGetOrgDetailsBloc()..add(getOrgDetails()),
        create: (context) => sl<RemoteGetOrgDetailsBloc>()..add(const getOrgDetails()),
        //create: (context) => sl<RemoteBookingsBloc>()..add(const GetBookings()),
    child: Scaffold(
      appBar: _buildAppbar(context),
      body: MultiBlocListener(
        listeners: [
          // BlocListener<RemoteDeleteOrgDetailsBloc, RemoteDeleteOrgDetailsState>(
          //   listener: (context, state) {
          //     if (state is RemoteDeleteOrgDetailsDone) {
          //       // Check if booking details are available and not null
          //       final bookingDetails = context.read<RemoteBookingsBloc>().state.bookingDetailsApiResponse;
          //       if (bookingDetails?.bookingDetails.isNotEmpty ?? false) {
          //         // Show a Snackbar indicating that organization details cannot be deleted while active bookings are available
          //         ScaffoldMessenger.of(context).showSnackBar(
          //           const SnackBar(
          //             content: Text('Cannot delete. Active bookings are available.'),
          //             duration: Duration(seconds: 2),
          //           ),
          //         );
          //       } else {
          //         ScaffoldMessenger.of(context).showSnackBar(
          //           const SnackBar(
          //             content: Text('Organization details deleted successfully'),
          //             duration: Duration(seconds: 2),
          //           ),
          //         );
          //         Future.delayed(const Duration(seconds: 2), () {
          //           Navigator.pop(context); // Pop back to the previous screen
          //         });
          //       }
          //     } else if (state is RemoteDeleteOrgDetailsError) {
          //       ScaffoldMessenger.of(context).showSnackBar(
          //         const SnackBar(
          //           content: Text('Failed to delete organization details'),
          //           duration: Duration(seconds: 2),
          //         ),
          //       );
          //     }
          //   },
          // ),

          BlocListener<RemoteSaveOrgDetailsBloc, RemoteSaveOrgDetailsState>(
            listener: (context, state) {
              if (state is RemoteSaveOrgDetailsDone) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Organization details saved successfully'),
                    duration: Duration(seconds: 2), // Adjust duration as needed
                  ),

                );
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.pop(context); // Pop back to the previous screen
                });

              } else if (state is RemoteSaveOrgDetailsError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Failed to save organization details'),
                    duration: Duration(seconds: 2), // Adjust duration as needed
                  ),
                );
              }
            },
          ),
          BlocListener<RemoteDeleteOrgDetailsBloc, RemoteDeleteOrgDetailsState>(
            listener: (context, state) {
              if (state is RemoteDeleteOrgDetailsDone) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Organization details deleted successfully'),
                      duration: Duration(seconds: 2), // Adjust duration as needed
                ),
                );
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.pop(context); // Pop back to the previous screen
                });
              } else if (state is RemoteDeleteOrgDetailsError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Failed to delete organization details'),
                    duration: Duration(seconds: 2), // Adjust duration as needed
                  ),
                );
              }
            },
          ),
        ],
        child: _buildBody(),
      ),
    ),
    );
  }
  AppBar _buildAppbar(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return AppBar(
      title: const Text(organization),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          // Navigate back when the back button is pressed
          context.pop();
        },
      ),
      actions: [
// <<<<<<< HEAD
//         Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Row(
//             children: [
//               TextButton(
//                 onPressed: () {
//                   // Add your delete action here
//                 },
//                 child: (Image.asset('assets/images/deleteicon.png') ),
//
//               ),
//               TextButton(
//                 onPressed: () {
//                   // Add your save action here
//                 },
//                 child: Text(
//                   'Save',
//                   style: TextStyle(color:booking_green,fontSize: 15,fontFamily: 'Montserrat'),
//                 ),
//               ),
//             ],
// =======
        IconButton(
          onPressed: () {
            // print('om pressed ${}');
            print('delete icon pressed');
            //context.read<RemoteDeleteVehicleDetailsBloc>().add(DeleteVehicleDetailsEvent());
            context.read<RemoteDeleteOrgDetailsBloc>().add(DeleteOrgDetailsEvent());
            },
          icon: const Icon(Icons.delete),
        ),
        TextButton(
          onPressed: () {
            context.read<RemoteSaveOrgDetailsBloc>().add(saveOrgDetails());
          },
          child: const Text(
            save,
            style: TextStyle(color: green),
          ),
        ),
      ],
    );
  }

  _buildBody() {
    return BlocBuilder<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
      builder: (_, state) {
        if (state is RemoteGetOrgDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteGetOrgDetailsError) {
// <<<<<<< HEAD
//           return const Center(child: Icon(Icons.refresh));
// =======
          return const Center(child: Text("Error occurred"));
        }
        if (state is RemoteGetOrgDetailsDone) {
          return EditOrgDetailsWidget(
              getOrgDetailsApiResponse: state.getOrgDetailsApiResponse);
        }
        return const SizedBox();
      },
    );
  }
}
