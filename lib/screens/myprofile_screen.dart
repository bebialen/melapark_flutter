import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_builder.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profile_screen.dart';

import '../widgets/screen_widgets/my_profile_screen/drawer_profilepage.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
        // decoration:
        //     BoxDecoration(border: Border.all(color: Colors.red, width: 2)),
        children: [
          Expanded(
              flex: 1,
              child: ScreenBuilderWidget(
                child:DrawerProfilePage(
                child: _buildBody(),
              )))
        ]);
  }

  _buildBody() {
    return BlocBuilder<RemoteGetProfileDetailsBloc,
        RemoteGetProfileDetailsState>(builder: (_, state) {
      if (state is RemoteGetProfileDetailsLoading) {
        return const Center(child: CupertinoActivityIndicator());
        // return const Center(child: ProfileWidget());
      }
      if (state is RemoteGetProfileDetailsError) {
        return const Center(child: Icon(Icons.refresh));
      }
      if (state is RemoteGetProfileDetailsDone) {
        return Center(
          child: ProfileWidget(
            profileDetailsApiResponse: state.getProfileDetails ,
          ),
        );
      }
      return const SizedBox(
        child: Text('No profile Details available'),
      );
    });
  }
}
