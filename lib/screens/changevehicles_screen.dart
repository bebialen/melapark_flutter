import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../blocks/getVehicleDetails/remote_getprofiledetails_state.dart';
import '../blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import '../widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';

class ChangeVehicleDetailsPage extends StatelessWidget {
  const ChangeVehicleDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteGetVehicleDetailsBloc, RemoteGetVehicleDetailsState>(
      builder: (context, state) {
        if (state is RemoteGetVehicleDetailsLoading) {
          return Center(
            child: CupertinoActivityIndicator(),
          );
        } else if (state is RemoteGetVehicleDetailsError) {
          return Center(
            child: Icon(Icons.refresh),
          );
        } else if (state is RemoteGetVehicleDetailsDone) {
          return Scaffold(
            appBar: AppBar(
              title: Text('Vehicle'),
              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.delete),
                ),
                TextButton(
                  onPressed: () {
                    // context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent(tokenKey,'','','',1,1,'',));
                  },
                  child: Text(
                    'Save',
                    style: TextStyle(color: Colors.green),
                  ),
                )
              ],
              leading: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            body: _buildBody(),
          );
        } else {
          return SizedBox(
            child: Text('No profile details available'),
          );
        }
      },
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RemoteGetVehicleDetailsBloc, RemoteGetVehicleDetailsState>(
      builder: (context, state) {
        if (state is RemoteGetVehicleDetailsLoading) {
          return Center(
            child: CupertinoActivityIndicator(),
          );
        } else if (state is RemoteGetVehicleDetailsError) {
          return Center(
            child: Icon(Icons.refresh),
          );
        } else if (state is RemoteGetVehicleDetailsDone) {
          return ChangeVehicleDetailsWidget(vehicleDetailsApiResponse: state.getVehicleDetails);
        } else {
          return SizedBox(
            child: Text('No profile details available'),
          );
        }
      },
    );
  }
}
