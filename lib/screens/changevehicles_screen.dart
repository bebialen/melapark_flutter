import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../blocks/getVehicleDetails/remote_getprofiledetails_state.dart';

import '../core/constants/text_constants.dart';
import '../widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';

Future<void> login_token = SharedPreferencesHelper.getLoginToken();

class ChangeVehicleDetailsPage extends StatelessWidget {
  const ChangeVehicleDetailsPage({Key? key, })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppbar(context),
      body: _buildBody(),
    );
  }

  AppBar _buildAppbar(BuildContext context) {
    
    return AppBar(

      title: Text(changeProfile),
      leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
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
            return  ChangeVehicleDetailsWidget(vehicleDetailsApiResponse: state.getVehicleDetails);

          }
          return const SizedBox(
            child: Text(noProfile),
// >>>>>>> 4e558f848b0a2e92e717cf474de366a2b89eddc9
//           );
//         } else if (state is RemoteGetVehicleDetailsError) {
//           return Center(
//             child: Icon(Icons.refresh),
//           );
//         } else if (state is RemoteGetVehicleDetailsDone) {
//           return ChangeVehicleDetailsWidget(vehicleDetailsApiResponse: state.getVehicleDetails);
//         } else {
//           return SizedBox(
//             child: Text('No profile details available'),
//           );
//         }
          ); },
    );
  }


}



