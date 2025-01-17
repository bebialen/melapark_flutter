import 'dart:io';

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
  bool showDeleteButton = false;
  bool showSaveButton = false;
  @override
  void initState() {
    super.initState();
    context.read<RemoteGetVehicleDetailsBloc>().add(const getVehicleDetails());


  }

  void showSave(){
    setState(() {
      showSaveButton = true;
    });
  }
  void hideSave(){
    setState(() {
      showSaveButton = false;
    });
  }


  void showDelete(){
    setState(() {
      showDeleteButton = true;
    });
  }
  void hideDelete(){
    setState(() {
      showDeleteButton = false;
    });
  }
  @override
  Widget build(BuildContext context) {

    return MultiBlocListener(
      listeners: [
        BlocListener<RemoteDeleteVehicleDetailsBloc, RemoteDeleteVehicleDetailsState>(
          listener: (context, state) {
            if (state is RemoteDeleteVehicleDetailsDone ) {
              if(state.deleteVehicleDetails?.logCodes[0].logCode == 4042){

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.actVehBook),
                    duration: Duration(seconds: 2), // Adjust duration as needed
                  ),
                );

              }
              else{

                context.pop();
                context.read<RemoteGetVehicleDetailsBloc>().add(const getVehicleDetails());
                context.read<RemoteGetProfileDetailsBloc>().add(const getProfileDetails());
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context)!.vehDel),
                    duration: Duration(seconds: 2), // Adjust duration as needed
                  ),
                );

              }

            }
          },
        ),
        BlocListener<RemoteSaveVehicleDetailsBloc,
            RemoteSaveVehicleDetailsState>(listener: (context, state) {


          if (state is RemoteSaveVehicleDetailsDone) {

            if(state.saveVehicleDetails?.logCodes[0].logCode == 1064){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.vehExist),
                  duration: Duration(seconds: 6),
                  action: SnackBarAction(

                    label: AppLocalizations.of(context)!.close,
                    onPressed: () {
                      // Code to execute when the close button is pressed
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    },
                  ),
                ),
              );



            }else{
              context.read<RemoteGetProfileDetailsBloc>().add(const getProfileDetails());
              context.read<RemoteGetVehicleDetailsBloc>().add(const getVehicleDetails());
              context.pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(AppLocalizations.of(context)!.
                  vehSave),
                  duration: Duration(seconds: 2), // Adjust duration as needed
                ),
              );

            }

          }

          else {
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
                surfaceTintColor:Theme.of(context as BuildContext).scaffoldBackgroundColor ,
                // foregroundColor: Theme.of(context as BuildContext).appBarTheme.backgroundColor,
                // foregroundColor: Colors.pink,
                backgroundColor: Theme.of(context as BuildContext).appBarTheme.backgroundColor,

                // foregroundColor:Theme.of(context as BuildContext).scaffoldBackgroundColor ,

                title:  Text(AppLocalizations.of(context)!.veh,style: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.w500),),
                centerTitle: false,
                titleTextStyle: TextStyle(color: Theme.of(context).appBarTheme.titleTextStyle?.color,fontSize:20,
                  fontFamily: "Montserrat-Regular",
                ),
                actions: [
                  if(showDeleteButton)IconButton(
                    onPressed: () {
                      _showDeleteConfirmationDialog(context);
                      print('delete icon pressed');

                    },
                    icon:  Icon(Icons.delete,color: Theme.of(context).shadowColor, ),
                  ),
                  if(showSaveButton)
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());}
                      print('save button pressed');
                    },
                    child:  Text(
                      AppLocalizations.of(context)!.
                      save,
                      style: TextStyle(color:Theme.of(context).splashColor,fontFamily: "Segoe UI", fontSize: 20,),
                    ),

                  ),
                ],
                leading: Platform.isIOS
                    ? CupertinoNavigationBarBackButton(  // iOS-specific back button
                  color: Theme.of(context).splashColor,  // Same splashColor for both
                  onPressed: () {
                    Navigator.pop(context);  // Pop the current route on iOS
                  },
                )
                    : IconButton(  // Android or other platforms
                  icon: const Icon(Icons.arrow_back),
                  color: Theme.of(context).splashColor,  // Same splashColor for both
                  onPressed: () {
                    Navigator.pop(context);  // Pop the current route on Android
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
                onSelectVehicle:(){
                  showDelete();

                },
                onDeselectVehicle:(){
                  hideDelete();


                },
                onSelectVehicleSave:(){
                  showSave();

                },
                onDeselectVehicleSave:(){
              hideSave();

            },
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
  void _showDeleteConfirmationDialog(BuildContext _context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 30,
          ),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          content: Text(AppLocalizations.of(context)!.delVeh, style: TextStyle(fontSize: 17,
            fontFamily: "Segoe UI",),),
          surfaceTintColor: Theme.of(context).unselectedWidgetColor,
          actions: <Widget>[
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: Text(AppLocalizations.of(context)!.no,style: TextStyle(color: booking_green),),
            ),
            TextButton(
              onPressed: () {
                _context.read<RemoteDeleteVehicleDetailsBloc>().add(DeleteVehicleDetailsEvent());
                context.pop();
              },
              child: Text(AppLocalizations.of(context)!.yes,style: TextStyle(color: booking_green),),
            ),
          ],
        );
      },
    );
  }
}
