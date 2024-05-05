import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profile_screen.dart';

import '../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../blocks/getVehicleDetails/remote_getprofiledetails_state.dart';
import '../widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';

class ChangeVehicleDetailsPage extends StatelessWidget {
  const ChangeVehicleDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(context),
      body: _buildBody(),
    );
  }

  AppBar _buildAppbar(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double appBarHeight = screenHeight * 0.15;
    return AppBar(
      title: Container(
        padding: EdgeInsets.fromLTRB(0, 0, 100, 0),
        child: Text('Vehicle'),
      ),
      actions: [
        IconButton(onPressed: null, icon:Icon(Icons.delete) ),
        TextButton(onPressed: null, child: Text('Save', style: TextStyle(color: Colors.green),))
      ],

      leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
          // Navigate back when the back button is pressed
          Navigator.pop(context);
        },
      ),
    );
  }
  _buildBody() {
    return BlocBuilder<RemoteGetVehicleDetailsBloc, RemoteGetVehicleDetailsState>(
        builder: (_, state) {
          if (state is RemoteGetVehicleDetailsLoading) {
            return const Center(child: CupertinoActivityIndicator());
            // return const Center(child: ProfileWidget());


          }
          if (state is RemoteGetVehicleDetailsError) {
            return const Center(child: Icon(Icons.refresh));
          }
          if (state is RemoteGetVehicleDetailsDone) {
            return ChangeVehicleDetailsWidget(
                vehicleDetailsApiResponse: state.getVehicleDetails!
              );

          }
          return const SizedBox(
            child: Text('No profile Details available'),
          );
        });
  }
}

