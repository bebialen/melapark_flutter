import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_state.dart';
import 'package:winpark/core/constants/text_constants.dart';
import '../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../blocks/getVehicleDetails/remote_getprofiledetails_state.dart';
import '../blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import '../blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import '../blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import '../core/constants/Ui_Colors.dart';
import '../widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ChangeVehicleDetailsPage extends StatefulWidget {
  const ChangeVehicleDetailsPage({Key? key}) : super(key: key);

  @override
  _ChangeVehicleDetailsPageState createState() =>
      _ChangeVehicleDetailsPageState();
}

class _ChangeVehicleDetailsPageState extends State<ChangeVehicleDetailsPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    RemoteSaveVehicleDetailsBloc _saveVehicleDetailsBloc =
        BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);

    return MultiBlocListener(
      listeners: [
        BlocListener<RemoteDeleteVehicleDetailsBloc,
            RemoteDeleteVehicleDetailsState>(
          listener: (context, state) {
            if (state is RemoteDeleteVehicleDetailsDone) {
              context.pop();
              context
                  .read<RemoteGetVehicleDetailsBloc>()
                  .add(const getVehicleDetails());
              context
                  .read<RemoteGetProfileDetailsBloc>()
                  .add(const getProfileDetails());
              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                  content: Text(AppLocalizations.of(context)!.vehDel),
                  duration: Duration(seconds: 2), // Adjust duration as needed
                ),
              );
            }
          },
        ),
        BlocListener<RemoteSaveVehicleDetailsBloc,
            RemoteSaveVehicleDetailsState>(listener: (context, state) {
          if (state is SaveVehicleDetailsValidation) {
            context
                .read<RemoteGetVehicleDetailsBloc>()
                .add(const getVehicleDetails());
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                duration:
                    const Duration(seconds: 2), // Adjust duration as needed
              ),
            );
          }
          if (state is RemoteSaveVehicleDetailsDone) {
            context
                .read<RemoteGetProfileDetailsBloc>()
                .add(const getProfileDetails());
            context
                .read<RemoteGetVehicleDetailsBloc>()
                .add(const getVehicleDetails());
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(
                content: Text(AppLocalizations.of(context)!.
                vehSave),
                duration: Duration(seconds: 2), // Adjust duration as needed
              ),
            );
          }
          if (state is SaveVehicleDetailsValidation) {
            print('the message from logcode ${state.message}');
          } else {
            print('an error occured');
          }
        }),
      ],
      child: BlocBuilder<RemoteGetVehicleDetailsBloc,
          RemoteGetVehicleDetailsState>(
        builder: (context, state) {
          if (state is RemoteGetVehicleDetailsLoading) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          } else if (state is RemoteGetVehicleDetailsError) {
            return const Center(
              child: Icon(Icons.refresh),
            );
          } else if (state is RemoteGetVehicleDetailsDone) {
            return Scaffold(
              resizeToAvoidBottomInset:
                  false, //to avoid overflow while using keyboard
              appBar: AppBar(
                title:  Text(AppLocalizations.of(context)!.veh),
                actions: [
                  IconButton(
                    onPressed: () {
                      // print('om pressed ${}');
                      print('delete icon pressed');
                      context
                          .read<RemoteDeleteVehicleDetailsBloc>()
                          .add(DeleteVehicleDetailsEvent());
                    },
                    icon: const Icon(Icons.delete),
                  ),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        context
                            .read<RemoteSaveVehicleDetailsBloc>()
                            .add(SaveVehicleDetailsEvent());
                      }
                    },
                    child:  Text(
                      AppLocalizations.of(context)!.
                      save,
                      style: TextStyle(color: green),
                    ),
                  )
                ],
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              body: _buildBody(),
            );
          } else {
            return  SizedBox(
              child: Text(AppLocalizations.of(context)!.noProfile),
            );
          }
        },
      ),
    );
  }

  Widget _buildBody() {
    return Container(
      child: BlocBuilder<RemoteGetVehicleDetailsBloc,
          RemoteGetVehicleDetailsState>(
        builder: (context, state) {
          if (state is RemoteGetVehicleDetailsLoading) {
            return const Center(
              child: CupertinoActivityIndicator(),
            );
          } else if (state is RemoteGetVehicleDetailsError) {
            return const Center(
              child: Icon(Icons.refresh),
            );
          } else if (state is RemoteGetVehicleDetailsDone) {
            return ChangeVehicleDetailsWidget(
                vehicleDetailsApiResponse: state.getVehicleDetails,
                formKey: _formKey);
          } else {
            return  SizedBox(
              child: Text(AppLocalizations.of(context)!.
              noProfile),
            );
          }
        },
      ),
    );
  }
}
