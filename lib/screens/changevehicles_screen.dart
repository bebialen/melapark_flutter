
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_state.dart';
import 'package:winpark/core/constants/darkTheme_Colors.dart';
import '../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../blocks/getVehicleDetails/remote_getprofiledetails_state.dart';
import '../blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import '../blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import '../blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import '../widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';




class ChangeVehicleDetailsPage extends StatefulWidget {
  const ChangeVehicleDetailsPage({Key? key}) : super(key: key);

  @override
  _ChangeVehicleDetailsPageState createState() =>
      _ChangeVehicleDetailsPageState();
}

class _ChangeVehicleDetailsPageState extends State<ChangeVehicleDetailsPage> {
  @override
  Widget build(BuildContext context) {
    // final CustomThemeExtension customTheme = Theme.of(context).extension<CustomThemeExtension>()!;
    RemoteSaveVehicleDetailsBloc _saveVehicleDetailsBloc = BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);




    return Material(
      child: MultiBlocListener(
        listeners: [
          BlocListener<RemoteDeleteVehicleDetailsBloc, RemoteDeleteVehicleDetailsState>(
            listener: (context, state) {
              context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Vehicle details Deleted successfully'),
                  duration: Duration(seconds: 2), // Adjust duration as needed
                ),
              );
            },
          ),
          BlocListener<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
            listener: (context, state) {
      
              if (state is RemoteSaveVehicleDetailsDone) {
                context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("vehicle Details Saved Successfully"),
                    duration: Duration(seconds: 2), // Adjust duration as needed
                  ),
                );
              }else{
      
              }
              // if (state is RemoteSaveVehicleDetailsDone) {
              //   context.read<RemoteGetVehicleDetailsBloc>().add(
              //       getVehicleDetails());
              //   ScaffoldMessenger.of(context).showSnackBar(
              //     SnackBar(
              //       content: Text('vehicle details saved sucessfully'),
              //       duration: Duration(seconds: 2), // Adjust duration as needed
              //     ),
              //   );
                //
                // }if(state is SaveVehicleDetailsValidation){
                //   print('the message from logcode ${state.message}');
                // }else{
                //   print('an error occured');
              }
              // if(state is RemoteSaveVehicleDetailsDone){
              //   // print("Your logcode is ${state.saveVehicleDetails?.logCodes[0].logCode==1060}");
              //   if (state.saveVehicleDetails?.logCodes[0].logCode==1064){
              //
              //     print(state.saveVehicleDetails?.logCodes[0].logMsg);
              //   }else{
      
              //   }
              // }
      
            ),
          // BlocListener<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
          //   listener: (context, state) {
          //     if(state is RemoteSaveVehicleDetailsDone){
          //       // print("Your logcode is ${state.saveVehicleDetails?.logCodes[0].logCode==1060}");
          //       if (state.saveVehicleDetails?.logCodes[0].logCode==1064){
          //
          //         print(state.saveVehicleDetails?.logCodes[0].logMsg);
          //       }else{
          //         context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
          //         ScaffoldMessenger.of(context).showSnackBar(
          //           SnackBar(
          //             content: Text('Vehicle details saved successfully'),
          //             duration: Duration(seconds: 2), // Adjust duration as needed
          //           ),
          //         );
          //       }
          //     }},
          // ),
          // BlocListener<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
          //   listener: (context, state) {
          //
          //
          //     if (state.saveVehicleDetails?.logCodes[1]==1060) {
          //       // print(state.saveVehicleDetails?.logCodes);
          //       // context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
          //       ScaffoldMessenger.of(context).showSnackBar(
          //         SnackBar(
          //           content: Text("Vehicle details already exists"),
          //           // Show the error message from the state
          //           duration: Duration(seconds: 2),
          //         ),
          //       );
          //     }
          //
          //   } ),
        ],
        child: BlocBuilder<RemoteGetVehicleDetailsBloc, RemoteGetVehicleDetailsState>(
          builder: (context, state) {
            final cardTheme = Theme.of(context).cardTheme.color;

            // final CustomThemeExtension customTheme = Theme.of(context).extension<CustomThemeExtension>()!;
      
      
      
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
                  resizeToAvoidBottomInset:false, //to avoid overflow while using keyboard
                appBar: AppBar(
                  title: const Text('Vehicle'),
                  actions: [
                    IconButton(
                      onPressed: () {
                        // print('om pressed ${}');
                        print('delete icon pressed');
                        context.read<RemoteDeleteVehicleDetailsBloc>().add(DeleteVehicleDetailsEvent());
                      },
                      icon: const Icon(Icons.delete),
                    ),
                    TextButton(
                      onPressed: () {
                        print(_saveVehicleDetailsBloc.vehno2);
                        print(_saveVehicleDetailsBloc.vehno);
                        print(_saveVehicleDetailsBloc.vehno3);
                        print(_saveVehicleDetailsBloc.isowner);
                        print(_saveVehicleDetailsBloc.isprimary);
                        print(_saveVehicleDetailsBloc.segment);
                        print(_saveVehicleDetailsBloc.vehtype);
                        print(_saveVehicleDetailsBloc.isedit);
                        print(_saveVehicleDetailsBloc.isId);
                        //
                        // if (_saveVehicleDetailsBloc.vehno!=null && _saveVehicleDetailsBloc.vehno!=''&&
                        // _saveVehicleDetailsBloc.vehno2!=null&&_saveVehicleDetailsBloc.vehno2!=''
                        //     &&_saveVehicleDetailsBloc.vehno3!=null&&_saveVehicleDetailsBloc.vehno3!=''){
                        //   context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                        //
                        // }if(_saveVehicleDetailsBloc.segment==null){
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     SnackBar(
                        //       content: Text('Select a segment'),
                        //       duration: Duration(seconds: 2), // Adjust duration as needed
                        //     ),
                        //   );
                        // }else{
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     SnackBar(
                        //       content: Text('Fields cannot be empty'),
                        //       duration: Duration(seconds: 2), // Adjust duration as needed
                        //     ),
                        //   );
                        // }
                        context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
      
                        // context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                        // context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                      },
      
                      child: const Text(
      
                        'Save',
                        style: TextStyle(color:cardColor),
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
              return const SizedBox(
                child: Text('No profile details available'),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildBody() {
    return Container(
      child: BlocBuilder<RemoteGetVehicleDetailsBloc, RemoteGetVehicleDetailsState>(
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
            );
          } else {
            return const SizedBox(
              child: Text('No profile details available'),
            );
          }
        },
      ),
    );
  }
}

