import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/colors/gf_color.dart';
import 'package:getwidget/components/list_tile/gf_list_tile.dart';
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
import 'package:winpark/widgets/screen_widgets/supportscreen.dart';
import '../blocks/bookings/remote_bookings_bloc.dart';
import '../blocks/deleteorgdetails/remote_deleteorgdetails_state.dart';
import '../blocks/saveorgdetails/remote_saveorgdetails_state.dart';
import '../core/constants/Ui_Colors.dart';
import '../core/constants/router_constants.dart';
import '../core/constants/text_constants.dart';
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
  bool _showDelete = false;
  bool _showSave = false;

  void hideDelete() {
    setState(() {
      _showDelete = false;
    });
  }

  void showDelete() {
    setState(() {
      _showDelete = true;
    });
  } void showSave() {
    setState(() {
      _showSave = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: MultiBlocListener(
        listeners: [
          BlocListener<RemoteSaveOrgDetailsBloc, RemoteSaveOrgDetailsState>(
            listener: (context, state) {
              if (state is RemoteSaveOrgDetailsError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.saveFail),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else if (state is RemoteSaveOrgDetailsDone) {
                context.read<RemoteGetOrgDetailsBloc>().add(const getOrgDetails());
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.saveOrg),
                    duration: Duration(seconds: 1),
                  ),
                );
                context
                    .read<RemoteGetProfileDetailsBloc>()
                    .add(const getProfileDetails());
                context.pop();
                if (state.saveOrgDetails?.response[1][0]['valid'] == 0) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(contentPadding: EdgeInsets.fromLTRB(17, 20, 17, 20),

                        insetPadding: const EdgeInsets.all(30),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                        ),
                        content: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                AppLocalizations.of(context)!.dialog,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontFamily: "Segoe UI",
                                ),
                              ),
                            ),
                          ],
                        ),
                        surfaceTintColor: booking_white,
                        actionsPadding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 5.0), // Adjust padding to reduce space

                        actions: <Widget>[
                          Container(
                            height: 35,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    context.pop();
                                  },
                                  child: Text(
                                    AppLocalizations.of(context)!.close,
                                    style: TextStyle(
                                      color: booking_green,
                                      fontFamily: "Montserrat-Regular",
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10), // Add some space between the buttons
                                TextButton(
                                  onPressed: () {
                                    context.pushNamed(RouterPath.supportScreen);
                                  },
                                  child: Text(
                                    AppLocalizations.of(context)!.help,
                                    style: TextStyle(
                                      color: booking_green,
                                      fontFamily: "Montserrat-Regular",
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                }
              } else if (state is RemoteSaveOrgExist) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
                    content:  Text(AppLocalizations.of(context)!.orgExist),
                    action: SnackBarAction(
                      label: AppLocalizations.of(context)!.close,
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      },
                    ),
                    duration: const Duration(milliseconds: 2000),
                    behavior: SnackBarBehavior.floating, // Make the SnackBar floating
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0, // Inner padding for SnackBar content.
                    ),
                  ),
                );
              } else if (state is RemoteSaveOrgEmailexist) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
                    content:  Text(AppLocalizations.of(context)!.orgEmailExist),
                    action: SnackBarAction(
                      label: AppLocalizations.of(context)!.close,
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      },
                    ),
                    duration: const Duration(milliseconds: 2000),
                    behavior: SnackBarBehavior.floating, // Make the SnackBar floating
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0, // Inner padding for SnackBar content.
                    ),
                  ),
                );
              }
            },
          ),
          BlocListener<RemoteDeleteOrgDetailsBloc, RemoteDeleteOrgDetailsState>(
            listener: (context, state) {
              if (state is RemoteDeleteOrgDetailsDone) {
                context.read<RemoteGetOrgDetailsBloc>().add(const getOrgDetails());

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.orgDel),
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
                    content: Text(AppLocalizations.of(context)!.saveFail),
                    duration: Duration(seconds: 2),
                  ),
                );
              } else if (state is RemoteDeleteOrgBookingExist) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.actBook),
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
                  surfaceTintColor: booking_white,
                  centerTitle: false,
                  title: Text(
                    AppLocalizations.of(context)!.organization,
                    style: TextStyle(
                        color:
                        Theme.of(context).appBarTheme.titleTextStyle?.color,
                        fontFamily: 'Segoe UI'),
                  ),
                  leading: Platform.isIOS
                      ? CupertinoNavigationBarBackButton(  // iOS-specific back button
                    color: Theme.of(context).indicatorColor,  // Consistent color for both platforms
                    onPressed: () {
                      context.pop();  // Pop the current route on iOS
                    },
                  )
                      : IconButton(  // Android or other platforms
                    icon: const Icon(
                      Icons.arrow_back,
                      color: booking_green,  // Color specific to the arrow icon
                    ),
                    onPressed: () {
                      context.pop();  // Pop the current route on Android
                    },
                    color: Theme.of(context).indicatorColor,  // Consistent color for both platforms
                  ),
                  actions: [
                    if (_showDelete)
                      IconButton(
                        onPressed: () {
                          print('delete icon pressed');
                          _showDeleteConfirmationDialog(context);
                        },
                        icon:  Icon(Icons.delete,color: Theme.of(context).indicatorColor,),
                      ),
                    if (_showSave)
                      TextButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context
                                .read<RemoteSaveOrgDetailsBloc>()
                                .add(saveOrgDetails());
                          }
                        },
                        child: Text(
                          AppLocalizations.of(context)!.save,
                          style: TextStyle(
                              color: booking_green,
                              fontFamily: 'Segoe UI',
                              fontSize: 20),
                        ),
                      ),
                  ],
                ),
                body: _buildBody(),
              );
            } else {
              return SizedBox(
                child: Text(AppLocalizations.of(context)!.noProfile),
              );
            }
          },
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
            formKey: _formKey,
            onSelectOrg: () {
              showDelete();
            },
            onDeSelectOrg: () {
              hideDelete();
              //showSave();

            }, onSelectSave: () {
            showSave();
          },
          );
        }
        return const SizedBox();
      },
    );
  }

  void _showDeleteConfirmationDialog(BuildContext _context) {

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(contentPadding: EdgeInsets.fromLTRB(30, 15, 40, 0),
          insetPadding: const EdgeInsets.all(30
          ),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          content: Text(
            AppLocalizations.of(context)!.confirmDeleteMessage,
            style: TextStyle(fontSize: 16,fontFamily: "Segoe UI"),
          ),
          surfaceTintColor: booking_white,
          actionsPadding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 10.0),
          actions: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.end,crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    context.pop();
                  },
                  child: Text(
                    AppLocalizations.of(context)!.no,
                    style: TextStyle(color: booking_green, fontFamily: "Montserrat-Regular"),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.pop();
                    _context.read<RemoteDeleteOrgDetailsBloc>().add(DeleteOrgDetailsEvent());
                  },
                  child: Container(
                    //width: 35,
                    child: Text(
                      AppLocalizations.of(context)!.yes,
                      style: TextStyle(color: booking_green, fontFamily: "Montserrat-Regular",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}