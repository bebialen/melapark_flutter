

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
  @override
  Widget build(BuildContext context) {
// <<<<<<< HEAD
//     // final CustomThemeExtension customTheme = Theme.of(context).extension<CustomThemeExtension>()!;
//     RemoteSaveVehicleDetailsBloc _saveVehicleDetailsBloc = BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);
//
//
//
//
//     return Material(
//       child: MultiBlocListener(
//         listeners: [
//           BlocListener<RemoteDeleteVehicleDetailsBloc, RemoteDeleteVehicleDetailsState>(
//             listener: (context, state) {
//               context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text('Vehicle details Deleted successfully'),
//                   duration: Duration(seconds: 2), // Adjust duration as needed
//                 ),
//               );
//             },
//           ),
//           BlocListener<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
//             listener: (context, state) {
//
//               if (state is RemoteSaveVehicleDetailsDone) {
//                 context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text("vehicle Details Saved Successfully"),
//                     duration: Duration(seconds: 2), // Adjust duration as needed
//                   ),
//                 );
//               }else{
//
//               }
//               // if (state is RemoteSaveVehicleDetailsDone) {
//               //   context.read<RemoteGetVehicleDetailsBloc>().add(
//               //       getVehicleDetails());
//               //   ScaffoldMessenger.of(context).showSnackBar(
//               //     SnackBar(
//               //       content: Text('vehicle details saved sucessfully'),
//               //       duration: Duration(seconds: 2), // Adjust duration as needed
//               //     ),
//               //   );
//                 //
//                 // }if(state is SaveVehicleDetailsValidation){
//                 //   print('the message from logcode ${state.message}');
//                 // }else{
//                 //   print('an error occured');
//               }
//               // if(state is RemoteSaveVehicleDetailsDone){
//               //   // print("Your logcode is ${state.saveVehicleDetails?.logCodes[0].logCode==1060}");
//               //   if (state.saveVehicleDetails?.logCodes[0].logCode==1064){
//               //
//               //     print(state.saveVehicleDetails?.logCodes[0].logMsg);
//               //   }else{
//
//               //   }
//               // }
//
//             ),
//           // BlocListener<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
//           //   listener: (context, state) {
//           //     if(state is RemoteSaveVehicleDetailsDone){
//           //       // print("Your logcode is ${state.saveVehicleDetails?.logCodes[0].logCode==1060}");
//           //       if (state.saveVehicleDetails?.logCodes[0].logCode==1064){
//           //
//           //         print(state.saveVehicleDetails?.logCodes[0].logMsg);
//           //       }else{
//           //         context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
//           //         ScaffoldMessenger.of(context).showSnackBar(
//           //           SnackBar(
//           //             content: Text('Vehicle details saved successfully'),
//           //             duration: Duration(seconds: 2), // Adjust duration as needed
//           //           ),
//           //         );
//           //       }
//           //     }},
//           // ),
//           // BlocListener<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
//           //   listener: (context, state) {
//           //
//           //
//           //     if (state.saveVehicleDetails?.logCodes[1]==1060) {
//           //       // print(state.saveVehicleDetails?.logCodes);
//           //       // context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
//           //       ScaffoldMessenger.of(context).showSnackBar(
//           //         SnackBar(
//           //           content: Text("Vehicle details already exists"),
//           //           // Show the error message from the state
//           //           duration: Duration(seconds: 2),
//           //         ),
//           //       );
//           //     }
//           //
//           //   } ),
//         ],
//         child: BlocBuilder<RemoteGetVehicleDetailsBloc, RemoteGetVehicleDetailsState>(
//           builder: (context, state) {
//             final cardTheme = Theme.of(context).cardTheme.color;
//
//             // final CustomThemeExtension customTheme = Theme.of(context).extension<CustomThemeExtension>()!;
//
//
//
//             if (state is RemoteGetVehicleDetailsLoading) {
//               return const Center(
//                 child: CupertinoActivityIndicator(),
//               );
//             } else if (state is RemoteGetVehicleDetailsError) {
//               return const Center(
//                 child: Icon(Icons.refresh),
//               );
//             } else if (state is RemoteGetVehicleDetailsDone) {
//               return Scaffold(
//                   resizeToAvoidBottomInset:false, //to avoid overflow while using keyboard
//                 appBar: AppBar(
//                   title: const Text('Vehicle'),
//                   actions: [
//                     IconButton(
//                       onPressed: () {
//                         // print('om pressed ${}');
//                         print('delete icon pressed');
//                         context.read<RemoteDeleteVehicleDetailsBloc>().add(DeleteVehicleDetailsEvent());
//                       },
//                       icon: const Icon(Icons.delete),
// =======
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
                backgroundColor: Theme.of(context as BuildContext).appBarTheme.backgroundColor,
                title:  Text(AppLocalizations.of(context)!.veh),
                centerTitle: false,
                titleTextStyle: TextStyle(color: Theme.of(context).appBarTheme.backgroundColor,fontSize:20),
                actions: [
                  IconButton(
                    onPressed: () {
                      // print('om pressed ${}');
                      print('delete icon pressed');
                      context
                          .read<RemoteDeleteVehicleDetailsBloc>()
                          .add(DeleteVehicleDetailsEvent());
                    },
                    icon:  Icon(Icons.delete,color: Theme.of(context).indicatorColor, ),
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
                      style: TextStyle(color:Theme.of(context).hoverColor),
                    ),
                    // TextButton(
                    //   onPressed: () {
                    //     print(_saveVehicleDetailsBloc.vehno2);
                    //     print(_saveVehicleDetailsBloc.vehno);
                    //     print(_saveVehicleDetailsBloc.vehno3);
                    //     print(_saveVehicleDetailsBloc.isowner);
                    //     print(_saveVehicleDetailsBloc.isprimary);
                    //     print(_saveVehicleDetailsBloc.segment);
                    //     print(_saveVehicleDetailsBloc.vehtype);
                    //     print(_saveVehicleDetailsBloc.isedit);
                    //     print(_saveVehicleDetailsBloc.isId);
                    //     //
                    //     // if (_saveVehicleDetailsBloc.vehno!=null && _saveVehicleDetailsBloc.vehno!=''&&
                    //     // _saveVehicleDetailsBloc.vehno2!=null&&_saveVehicleDetailsBloc.vehno2!=''
                    //     //     &&_saveVehicleDetailsBloc.vehno3!=null&&_saveVehicleDetailsBloc.vehno3!=''){
                    //     //   context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                    //     //
                    //     // }if(_saveVehicleDetailsBloc.segment==null){
                    //     //   ScaffoldMessenger.of(context).showSnackBar(
                    //     //     SnackBar(
                    //     //       content: Text('Select a segment'),
                    //     //       duration: Duration(seconds: 2), // Adjust duration as needed
                    //     //     ),
                    //     //   );
                    //     // }else{
                    //     //   ScaffoldMessenger.of(context).showSnackBar(
                    //     //     SnackBar(
                    //     //       content: Text('Fields cannot be empty'),
                    //     //       duration: Duration(seconds: 2), // Adjust duration as needed
                    //     //     ),
                    //     //   );
                    //     // }
                    //     context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                    //
                    //     // context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                    //     // context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
                    //   },
                    //
                    //   child: const Text(
                    //
                    //     'Save',
                    //     style: TextStyle(color:cardColor),
                    //   ),
                    //
                  ),
                ],
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  color: Theme.of(context).primaryColor,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
// <<<<<<< HEAD
//                 body: _buildBody(),
//               );
//             } else {
//               return const SizedBox(
//                 child: Text('No profile details available'),
//               );
//             }
//           },
//         ),
// =======
//               ),
              body: _buildBody(),
            );
          } else {
            return  SizedBox(
              child: Text(AppLocalizations.of(context)!.noProfile),
            );
          }
        },
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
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
