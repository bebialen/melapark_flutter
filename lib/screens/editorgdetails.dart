import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'package:winpark/blocks/saveorgdetails/remote_saveorgdetails_event.dart';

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
      title: const Text(organization),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          // Navigate back when the back button is pressed
          context.pop();
        },
      ),
      actions: [
        IconButton(
          onPressed: () {
            // Handle delete action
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

  Widget _buildBody() {
    return BlocBuilder<RemoteGetOrgDetailsBloc, RemoteGetOrgDetailsState>(
      builder: (_, state) {
        if (state is RemoteGetOrgDetailsLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is RemoteGetOrgDetailsError) {
          return const Center(child: Text("Error occurred"));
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
