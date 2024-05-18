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

class EditOrgDetailsPage extends StatefulWidget {
  const EditOrgDetailsPage({Key? key}) : super(key: key);

  @override
  _EditOrgDetailsPageState createState() => _EditOrgDetailsPageState();
}

class _EditOrgDetailsPageState extends State<EditOrgDetailsPage> {
  @override
  Widget build(BuildContext context) {
    RemoteSaveOrgDetailsBloc saveOrgDetailsBloc =
        BlocProvider.of<RemoteSaveOrgDetailsBloc>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider<RemoteGetOrgDetailsBloc>(
          create: (context) =>
              sl<RemoteGetOrgDetailsBloc>()..add(const getOrgDetails()),
        ),
        BlocProvider<RemoteBookingsBloc>(
          create: (context) =>
              sl<RemoteBookingsBloc>()..add(const GetBookings()),
        ),
      ],
      child: Scaffold(
        body: MultiBlocListener(
          listeners: [
            BlocListener<RemoteSaveOrgDetailsBloc, RemoteSaveOrgDetailsState>(
              listener: (context, state) {
                // if (state is RemoteSaveOrgDetailsDone) {
                //   ScaffoldMessenger.of(context).showSnackBar(
                //     const SnackBar(
                //       content: Text('Organization details saved successfully'),
                //       duration: Duration(seconds: 2),
                //     ),
                //   );
                //   // Future.delayed(const Duration(seconds: 2), () {
                //   //   Navigator.pop(context);
                //   // }
                //   //);
                // } else if (state is RemoteSaveOrgDetailsError) {
                //   ScaffoldMessenger.of(context).showSnackBar(
                //     const SnackBar(
                //       content: Text('Failed to save organization details'),
                //       duration: Duration(seconds: 2),
                //     ),
                //   );
                // }

                if (state is RemoteSaveOrgDetailsError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to save organization details'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
            ),
            BlocListener<RemoteDeleteOrgDetailsBloc,
                RemoteDeleteOrgDetailsState>(
              listener: (context, state) {
                if (state is RemoteDeleteOrgDetailsDone) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Organization details deleted successfully'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.pop(context);
                  });
                } else
                if (state is RemoteDeleteOrgDetailsError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Failed to delete organization details'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
            ),
          ],
          child: BlocBuilder<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
            builder: (context, state) {
              if (state is RemoteGetOrgDetailsLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is RemoteGetOrgDetailsError) {
                return const Center(child: Icon(Icons.refresh));
              }
              if (state is RemoteGetOrgDetailsDone) {
                return Scaffold(
                  resizeToAvoidBottomInset: false,
                  appBar: AppBar(
                    title: const Text(organization),
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        context.pop();
                      },
                    ),
                    actions: [
                      IconButton(
                        onPressed: () {
                          print('delete icon pressed');

                          context
                              .read<RemoteDeleteOrgDetailsBloc>()
                              .add(DeleteOrgDetailsEvent());
                        },
                        icon: const Icon(Icons.delete),
                      ),
                      TextButton(
                        onPressed: () {
                          // Validate that all required fields are not null and not empty (after trimming)
                        //   if (saveOrgDetailsBloc.email != null &&
                        //       saveOrgDetailsBloc.email!.trim().isNotEmpty &&
                        //       // saveOrgDetailsBloc.empid != null && saveOrgDetailsBloc.empid!.trim().isNotEmpty &&
                        //       saveOrgDetailsBloc.orgid != null &&
                        //       saveOrgDetailsBloc.orgid!.trim().isNotEmpty &&
                        //       saveOrgDetailsBloc.compid != null &&
                        //       saveOrgDetailsBloc.compid != '') {
                        //     // Check if empid is null, if so, pass an empty string
                        //     String empidToSave = saveOrgDetailsBloc.empid ?? '';
                        //
                        //     // Fetch existing compid values from the API response
                        //     final existingCompIds = state
                        //             .getOrgDetailsApiResponse?.orgDetails
                        //             .map((org) => org.compid)
                        //             .toList() ??
                        //         [];
                        //
                        //     // Check if saveOrgDetailsBloc.compid already exists in the list of existing compid values
                        //     if (existingCompIds
                        //         .contains(saveOrgDetailsBloc.compid)) {
                        //       // compid already exists, show SnackBar and do not save
                        //       ScaffoldMessenger.of(context).showSnackBar(
                        //         const SnackBar(
                        //           content: Text(
                        //               'Organization details already exists!'),
                        //           duration: Duration(seconds: 1),
                        //         ),
                        //       );
                        //     } else {
                        //       // compid is unique, proceed with save and show success SnackBar
                        //       context
                        //           .read<RemoteSaveOrgDetailsBloc>()
                        //           .add(saveOrgDetails());
                        //
                        //       // Show success SnackBar
                        //       ScaffoldMessenger.of(context).showSnackBar(
                        //         const SnackBar(
                        //           content: Text(
                        //               'Organization details saved successfully.'),
                        //           duration: Duration(seconds: 1),
                        //         ),
                        //       );
                        //
                        //       // Delay navigation to allow the SnackBar to be shown
                        //       Future.delayed(const Duration(seconds: 1), () {
                        //         Navigator.pop(context);
                        //       });
                        //     }
                        //   } else {
                        //     // Print error message indicating that saving is not possible due to missing or invalid fields
                        //     print(
                        //         "CANNOT SAVE: One or more fields are invalid or empty");
                        //     ScaffoldMessenger.of(context).showSnackBar(
                        //       const SnackBar(
                        //         content: Text(
                        //             'Unsuccessful! One or more fields are invalid or empty'),
                        //         duration: Duration(seconds: 1),
                        //       ),
                        //     );
                        //   }
                        // },
                          if (saveOrgDetailsBloc.email != null &&
                              saveOrgDetailsBloc.email!.trim().isNotEmpty &&
                              saveOrgDetailsBloc.orgid != null &&
                              saveOrgDetailsBloc.orgid!.trim().isNotEmpty &&
                              saveOrgDetailsBloc.compid != null &&
                              saveOrgDetailsBloc.compid!='') {

                            // Proceed with save and show success SnackBar
                            context.read<RemoteSaveOrgDetailsBloc>().add(saveOrgDetails());

                            // Show success SnackBar
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Organization details saved successfully.'),
                                duration: Duration(seconds: 1),
                              ),
                            );

                            // Delay navigation to allow the SnackBar to be shown
                            Future.delayed(const Duration(seconds: 1), () {
                              Navigator.pop(context);
                            });
                          } else {
                            // Print error message indicating that saving is not possible due to missing or invalid fields
                            print("CANNOT SAVE: One or more fields are invalid or empty");
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Unsuccessful! One or more fields are invalid or empty'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          }
                        },
                        child: const Text(
                          save,
                          style: TextStyle(color: green),
                        ),
                      ),
                    ],
                  ),
                  body: _buildBody(),
                );
              } else {
                return const SizedBox(
                  child: Text('No profile details available'),
                );
              }
            },
          ),
        ),
      ),
    );
  }

  _buildBody() {
    return BlocBuilder<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
      builder: (_, state) {
        if (state is RemoteGetOrgDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteGetOrgDetailsError) {
          return const Center(child: Icon(Icons.refresh));
        }
        if (state is RemoteGetOrgDetailsDone) {
          return EditOrgDetailsWidget(
            getOrgDetailsApiResponse: state.getOrgDetailsApiResponse,
          );
        }
        return const SizedBox();
      },
    );
  }
}
