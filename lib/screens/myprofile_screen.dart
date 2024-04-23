import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/profile_screen.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);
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
      title: const Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(left: 19.0),
          child: Text(
            'My Profile',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      flexibleSpace: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/home_img_bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      toolbarHeight: appBarHeight,
    );
  }

  _buildBody() {
    return BlocBuilder<RemoteGetProfileDetailsBloc, RemoteGetProfileDetailsState>(
        builder: (_, state) {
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

