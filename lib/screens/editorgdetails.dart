import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import '../blocks/getorgdetails/remote_getorgdetails_state.dart';
import '../core/constants/Ui_Colors.dart';
import '../core/constants/text_constants.dart';
import '../widgets/screen_widgets/EditOrgDetailsWidget.dart';

class EditOrgDetailsPage extends StatelessWidget {
  const EditOrgDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      title: Text(organization),
      leading: IconButton(
        icon: Icon(Icons.arrow_back),
        onPressed: () {
          // Navigate back when the back button is pressed
          Navigator.pop(context);
        },
      ),
      actions: [
        IconButton(
          onPressed: () {
            // Handle delete action
          },
          icon: Icon(Icons.delete),
        ),
        TextButton(
          onPressed: () {
            // Handle save action
          },
          child: Text(
            save,
            style: TextStyle(color: green),
          ),
        ),
      ],
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
      builder: (_, state) {
        if (state is RemoteGetOrgDetailsLoading) {
          return Center(child: CircularProgressIndicator());
        }
        if (state is RemoteGetOrgDetailsError) {
          return Center(child: Text("Error occurred"));
        }
        if (state is RemoteGetOrgDetailsDone) {
          return EditOrgDetailsWidget(
            getOrgDetailsApiResponse: state.getOrgDetailsApiResponse,
          );
        }
        return SizedBox();
      },
    );
  }
}
