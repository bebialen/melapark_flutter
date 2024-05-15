import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import '../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../blocks/getVehicleDetails/remote_getprofiledetails_state.dart';
import '../blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import '../blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import '../blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import '../widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';

class ChangeVehicleDetailsPage extends StatefulWidget {
  const ChangeVehicleDetailsPage({Key? key}) : super(key: key);

  @override
  _ChangeVehicleDetailsPageState createState() =>
      _ChangeVehicleDetailsPageState();
}

class _ChangeVehicleDetailsPageState extends State<ChangeVehicleDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<RemoteSaveVehicleDetailsBloc,
        RemoteSaveVehicleDetailsState>(
      listener: (context, state) {
        context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
        ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text('Vehicle details saved successfully'),
          duration: Duration(seconds: 2), // Adjust duration as needed
        ),
      );

        // if (state is RemoteSaveVehicleDetailsDone) {
        //   context.pop(true);
        // }
      },
      child: BlocBuilder<RemoteGetVehicleDetailsBloc,
          RemoteGetVehicleDetailsState>(
        builder: (context, state) {
          if (state is RemoteGetVehicleDetailsLoading) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          } else if (state is RemoteGetVehicleDetailsError) {
            return const Center(
              child: Icon(Icons.refresh),
            );
          } else if (state is RemoteGetVehicleDetailsDone) {
            return Scaffold(
              appBar: AppBar(
                title: const Text('Vehicle'),
                actions: [
                  IconButton(
                    onPressed: () {
                      context.read<RemoteDeleteVehicleDetailsBloc>()
                          .add(DeleteVehicleDetailsEvent());
                    },
                    icon: const Icon(Icons.delete),
                  ),
                  TextButton(
                    onPressed: () {

                      context.read<RemoteSaveVehicleDetailsBloc>()
                          .add(SaveVehicleDetailsEvent());
                      setState(() {
                        // ChangeVehicleDetailsWidget(
                        //     vehicleDetailsApiResponse: state.getVehicleDetails);

                      });
                    },
                    child: const Text(
                      'Save',
                      style: TextStyle(color: Colors.green),
                    ),
                  )
                ],
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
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
    );
  }

  Widget _buildBody() {
    return Container(
      child: BlocBuilder<RemoteGetVehicleDetailsBloc,
          RemoteGetVehicleDetailsState>(
        builder: (context, state) {
          if (state is RemoteGetVehicleDetailsLoading) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          } else if (state is RemoteGetVehicleDetailsError) {
            return const Center(
              child: Icon(Icons.refresh),
            );
          } else if (state is RemoteGetVehicleDetailsDone) {
            return ChangeVehicleDetailsWidget(
                vehicleDetailsApiResponse: state.getVehicleDetails);
          } else {
            return const SizedBox(
              child: Text('No profile details available'),
            );
          }
        },
      ),
    );
  }
}
