import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_state.dart';

import '../core/constants/text_constants.dart';
import '../widgets/screen_widgets/EditOrgDetailsWidget.dart';

class EditOrgDetailsPage extends StatelessWidget {
  const EditOrgDetailsPage({Key? key}) : super(key: key);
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
      title: Text(organization),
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
              getOrgDetailsApiResponse: state.getOrgDetailsApiResponse);
        }
        return const SizedBox();
      },
    );
  }
}
