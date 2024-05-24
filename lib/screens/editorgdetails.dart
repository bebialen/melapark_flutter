import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import 'package:winpark/blocks/deleteorgdetails/remote_deleteorgdetails_event.dart';
import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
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
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../widgets/screen_widgets/EditOrgDetailsWidget.dart';

class EditOrgDetailsPage extends StatefulWidget {
  const EditOrgDetailsPage({Key? key}) : super(key: key);

  @override
  _EditOrgDetailsPageState createState() => _EditOrgDetailsPageState();
}

class _EditOrgDetailsPageState extends State<EditOrgDetailsPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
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
                if (state is RemoteSaveOrgDetailsError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text(AppLocalizations.of(context)!.
                      saveFail),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else if (state is RemoteSaveOrgDetailsDone) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text(AppLocalizations.of(context)!.
                      saveOrg),
                      duration: Duration(seconds: 1),
                    ),
                  );
                  context
                      .read<RemoteGetProfileDetailsBloc>()
                      .add(const getProfileDetails());
                  context.pop();
                } else if (state is RemoteSaveOrgExist) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text(AppLocalizations.of(context)!.
                      orgExist),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else if (state is RemoteSaveOrgEmailexist) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text(AppLocalizations.of(context)!.
                      orgExist),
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
                  context
                      .read<RemoteGetProfileDetailsBloc>()
                      .add(const getProfileDetails());
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content:
                          Text(AppLocalizations.of(context)!.
                          orgDel),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  context
                      .read<RemoteGetProfileDetailsBloc>()
                      .add(const getProfileDetails());
                  context.pop();
                } else if (state is RemoteDeleteOrgDetailsError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text(AppLocalizations.of(context)!.
                      saveFail),
                      duration: Duration(seconds: 2),
                    ),
                  );
                } else if (state is RemoteDeleteOrgBookingExist) {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text(
                          AppLocalizations.of(context)!.
                          actBook),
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
                    title:  Text(AppLocalizations.of(context)!.organization),
                    centerTitle: false,
                    titleTextStyle: TextStyle(fontSize: 20, color: Theme.of(context).appBarTheme.titleTextStyle?.color),
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        context.pop();
                      },
                      color:Theme.of(context).indicatorColor,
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
                        color: Theme.of(context).indicatorColor,
                      ),
                      TextButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context
                                .read<RemoteSaveOrgDetailsBloc>()
                                .add(saveOrgDetails());
                          }
                        },
                        child:  Text(
                          AppLocalizations.of(context)!.save,
                          style: TextStyle(color: green),
                        ),
                      ),
                    ],
                  ),
                  body: _buildBody(),
                );
              } else {
                return  SizedBox(
                  child: Text(AppLocalizations.of(context)!.
                  noProfile),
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
              formKey: _formKey);
        }
        return const SizedBox();
      },
    );
  }
}
