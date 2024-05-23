import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_state.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';
import '../../../../../blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import '../../../../../blocks/getVehicleDetails/remote_getprofiledetails_event.dart';
import '../../../../../models/get_vehicledetails_model.dart';
import '../widgets/drop_down.dart';
import '../widgets/vehicle_number_textfield.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ChangeVehicleDetailsWidget extends StatefulWidget {
  final VehicleResponse? vehicleDetailsApiResponse;
// <<<<<<< HEAD
//   ChangeVehicleDetailsWidget({Key? key, this.vehicleDetailsApiResponse}) : super(key: key);
// =======
  final GlobalKey<FormState> formKey;
  ChangeVehicleDetailsWidget(
      {Key? key, this.vehicleDetailsApiResponse, required this.formKey})
      : super(key: key);
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558

  @override
  _ChangeVehicleDetailsWidgetState createState() => _ChangeVehicleDetailsWidgetState();
}

class _ChangeVehicleDetailsWidgetState extends State<ChangeVehicleDetailsWidget> {
  int selectedVehicleIndex = -1; // Initialize with -1 to indicate no selection
  bool showBottomWidget = false;
  String? initialControllerText1;
  String? initialControllerText2;
  String? initialControllerText3;

  @override
  Widget build(BuildContext context) {
// <<<<<<< HEAD
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           SizedBox(height: 5),
//           Center(child: Text("Select a vehicle to Edit")),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: List.generate(
//                 widget.vehicleDetailsApiResponse!.vehicles.length,
//                     (index) {
//                   final vehicle = widget.vehicleDetailsApiResponse!.vehicles[index];
//                   return Padding(
//                     padding: const EdgeInsets.only(right: 8.0, left: 2), // Adjust the right padding as needed
//                     child: Column(
//                       children: [
//                         SizedBox(height: 5),
//                         GFButton(
//                           onPressed: () {
//                             context.read<RemoteDeleteVehicleDetailsBloc>().add(OnChangeId(vehicle.id));
//                             context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
//
//                             context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisEdit(1));
//                             context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisId(vehicle.id));
//
//                             setState(() {
//                               showBottomWidget = true;
//                               if (selectedVehicleIndex == index) {
//                                 showBottomWidget = !showBottomWidget;
//                                 selectedVehicleIndex = index;
//                               } else {
//                                 initialControllerText1 = vehicle.vehicleNo?.substring(0, 4);
//                                 initialControllerText2 = vehicle.vehicleNo?.substring(4, 5);
//                                 initialControllerText3 = vehicle.vehicleNo?.substring(5);
//
//                                 selectedVehicleIndex = index;
//                               }
//                             });
//                           },
//                           text: vehicle.vehicleNo ?? '',
//                           shape: GFButtonShape.pills,
//                           type: GFButtonType.solid,
//                           color: selectedVehicleIndex == index ? green : booking_grey, // Change color based on selection
//                         ),
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               IconButton(
//                 onPressed: () {
//                   setState(() {
//                     initialControllerText1 = '';
//                     initialControllerText2 = '';
//                     initialControllerText3 = '';
//                     showBottomWidget = true;
//                     selectedVehicleIndex = -1; // Reset index to indicate adding new vehicle
//                     switchValue = true;
//                   });
//                 },
//                 icon: const Icon(Icons.add),
//               ),
//               const Text('Click here to add new vehicle')
//             ],
//           ),
//           if (showBottomWidget) buildBottomWidget(),
//         ],
//       ),
//     );
//   }
//
//   Widget buildBottomWidget() {
//     var vehicleType = ['Select a vehicle Type', 'Car'];
//     var vehicleSegment = ['Select Vehicle Segment', 'Hatchback', 'SUV', 'Sedan'];
//
//     TextEditingController controller1 = TextEditingController(text: initialControllerText1);
//     TextEditingController controller2 = TextEditingController(text: initialControllerText2);
//     TextEditingController controller3 = TextEditingController(text: initialControllerText3);
//
//     return Column(
//       children: [
//         Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             RoundedDropdownField(
//               items: vehicleType,
//               value: selectedVehicleType ?? vehicleType[0],
//               labelText: 'Vehicle Type',
//               hintText: 'Select',
//               onChanged: (newValue) {
//                 context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeVehType(newValue));
//                 setState(() {
//                   selectedVehicleType = newValue;
//                 });
//               },
//             ),
//             RoundedDropdownField(
//               items: vehicleSegment,
//               value: selectedVehicleSegment ?? vehicleSegment[0],
//               labelText: 'Segment',
//               hintText: 'Select',
//               onChanged: (newValue) {
//                 context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeSegment(newValue));
//                 setState(() {
//                   selectedVehicleSegment = newValue;
//                 });
//               },
//             ),
//             const SizedBox(height: 40),
//             Column(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.fromLTRB(15, 0, 80, 0),
//                   child: VehicleNumberTextField(
//                     controller1: controller1,
//                     controller2: controller2,
//                     controller3: controller3,
//                   ),
//                 ),
//                 BlocBuilder<RemoteSaveVehicleDetailsBloc, RemoteSaveVehicleDetailsState>(
//                   builder: (context, state) {
//                     if (state is SaveVehicleDetailsValidation) {
//                       context.read<RemoteGetVehicleDetailsBloc>().add(getVehicleDetails());
//                       context.read<RemoteSaveVehicleDetailsBloc>().add(SaveVehicleDetailsEvent());
//                       return Center(child: Text(state.message));
//                     } else {
//                       return const SizedBox.shrink();
//                     }
//                   },
//                 ),
//               ],
//             ),
//           ],
//         ),
//         const SizedBox(height: 30),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text('Set As Default'),
//             const SizedBox(width: 185),
//             SwitchExample(
//               defaultValue: selectedVehicleIndex != -1 && widget.vehicleDetailsApiResponse?.vehicles[selectedVehicleIndex].isPrimary == 1 ? true : false,
//               onChanged: (value) {
//                 context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeIsPrimary(value ? 1 : 0));
//               },
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         Column(
//           children: [
//             const SizedBox(height: 10),
//             const Text('Are You the Owner?'),
//             const SizedBox(height: 10),
//             ToggleSwitch(
//               minWidth: 90.0,
//               cornerRadius: 20.0,
//               activeBgColors: const [[green], [green]],
//               activeFgColor: booking_white,
//               inactiveBgColor: booking_grey,
//               inactiveFgColor: booking_white,
//               initialLabelIndex: selectedVehicleIndex != -1 && widget.vehicleDetailsApiResponse?.vehicles[selectedVehicleIndex].isPrimary == 1 ? 1 : 0,
//               totalSwitches: 2,
//               labels: const ['Yes', 'No'],
//               radiusStyle: true,
//               onToggle: (index) {
//                 context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisOwner(index == 0 ? 1 : 0));
//               },
//             ),
//             const SizedBox(height: 10),
//           ],
//         ),
//       ],
// =======
    RemoteSaveVehicleDetailsBloc saveVehDetailsBloc =
    BlocProvider.of<RemoteSaveVehicleDetailsBloc>(context);
    return Column(
      children: [
        const SizedBox(height: 10),
        Center(child: Text(AppLocalizations.of(context)!.
        vehSel)),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              widget.vehicleDetailsApiResponse!.vehicles.length,
                  (index) {
                final vehicle =
                widget.vehicleDetailsApiResponse!.vehicles[index];
                return Padding(
                  padding: const EdgeInsets.only(
                      right: 8.0,
                      left: 2), // Adjust the right padding as needed
                  child: Column(
                    children: [
                      const SizedBox(height: 5),
                      GFButton(
                        onPressed: () {

                          context.read<RemoteSaveVehicleDetailsBloc>().add(OnChangeisEdit(1));
                          context
                              .read<RemoteDeleteVehicleDetailsBloc>()
                              .add(OnChangeId(vehicle.id));
                          context
                              .read<RemoteGetVehicleDetailsBloc>()
                              .add(const getVehicleDetails());
                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeVehType(widget.vehicleDetailsApiResponse!
                                  .vehicles[index].vehicleType));
                          print(widget.vehicleDetailsApiResponse!
                              .vehicles[index].segment);
                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeSegment(widget.vehicleDetailsApiResponse!
                                  .vehicles[index].segment));
                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeIsPrimary(widget
                                  .vehicleDetailsApiResponse!
                                  .vehicles[index]
                                  .isPrimary));
                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeisOwner(widget.vehicleDetailsApiResponse!
                                  .vehicles[index].isOwner));

                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeVehNo(
                                  vehicle.vehicleNo?.substring(0, 4)));
                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeVehNo2(
                                  vehicle.vehicleNo?.substring(4, 5)));
                          context.read<RemoteSaveVehicleDetailsBloc>().add(
                              OnChangeVehNo3(vehicle.vehicleNo?.substring(5)));
                          context
                              .read<RemoteSaveVehicleDetailsBloc>()
                              .add(OnChangeSaveId(vehicle.id));

                          setState(() {
                            showBottomWidget = true;

                            initialControllerText1 =
                                vehicle.vehicleNo?.substring(0, 4);
                            initialControllerText2 =
                                vehicle.vehicleNo?.substring(4, 5);
                            initialControllerText3 =
                                vehicle.vehicleNo?.substring(5);

                            selectedVehicleIndex = index;
                          });
                        },
                        text: vehicle.vehicleNo ?? '',
                        textColor: Theme.of(context as BuildContext).primaryColor,
                        shape: GFButtonShape.pills,
                        type: GFButtonType.outline,
                        color: selectedVehicleIndex == index
                            ? green
                            : booking_grey, // Change color based on selection
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                context
                    .read<RemoteSaveVehicleDetailsBloc>()
                    .add(OnChangeSaveId(0));
                setState(() {
                  initialControllerText1 = '';
                  initialControllerText2 = '';
                  initialControllerText3 = '';
                  showBottomWidget = true;
                });
              },
              icon: const Icon(Icons.add),
            ),
            Text(AppLocalizations.of(context)!.
            addVehicle)///
          ],
        ),
        if (showBottomWidget) buildBottomWidget(saveVehDetailsBloc),
      ],
    );
  }

  Widget buildBottomWidget(RemoteSaveVehicleDetailsBloc saveVehDetailsBloc) {
    // var vehicleType = [AppLocalizations.of(context)!.
    // vehSelType,AppLocalizations.of(context)!.
    // car];//
    // var vehicleSegment = [
    //   AppLocalizations.of(context)!.
    //   vehSeg,
    //   AppLocalizations.of(context)!.
    //   hatchBack,
    //   AppLocalizations.of(context)!.
    //   suv,
    //   AppLocalizations.of(context)!.
    //   sed
    // ];//
    var vehicleType = [AppLocalizations.of(context)!.
    vehSelType, 'Car'];
    var vehicleSegment = [
      AppLocalizations.of(context)!.
      vehSeg,
      'Hatchback',
      'SUV',
      'Sedan'
    ];
//
    TextEditingController controller1 =
    TextEditingController(text: initialControllerText1);
    TextEditingController controller2 =
    TextEditingController(text: initialControllerText2);
    TextEditingController controller3 =
    TextEditingController(text: initialControllerText3);
    print("####");
    print(saveVehDetailsBloc.segment);
    return Form(
      key: widget.formKey,
      child: Column(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                padding: EdgeInsets.fromLTRB(15, 50, 15, 10),
                child: RoundedDropdownField(
                    items: vehicleType,
                    value: saveVehDetailsBloc.vehtype ?? vehicleType[0],
                    labelText:AppLocalizations.of(context)!.
                    vehType,//
                    hintText:AppLocalizations.of(context)!.
                    select,//
                    onChanged: (newValue) {
                      context
                          .read<RemoteSaveVehicleDetailsBloc>()
                          .add(OnChangeVehType(newValue));
                    },
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value == AppLocalizations.of(context)!.vehSelType) {
                        return AppLocalizations.of(context)!.
                        vehType;//
                      }
                      return null;
                    }),
              ),
              Container(
                padding: EdgeInsets.fromLTRB(15, 50, 15, 10),
                child: RoundedDropdownField(
                  items: vehicleSegment,
                  value: saveVehDetailsBloc.segment ?? vehicleSegment[0],
                  labelText: AppLocalizations.of(context)!.
                  seg,
                  hintText: AppLocalizations.of(context)!.
                  select,
                  validator: (value) {
                    if (value == null ||
                        value.isEmpty ||
                        value == AppLocalizations.of(context)!.
                        vehSeg) {
                      return AppLocalizations.of(context)!.plVehSeg;//
                    }
                    return null;
                  },
                  onChanged: (newValue) {
                    context
                        .read<RemoteSaveVehicleDetailsBloc>()
                        .add(OnChangeSegment(newValue));
                  },
                ),
              ),
              const SizedBox(height: 40),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(15, 0, 80, 0),
                    child: VehicleNumberTextField(
                      controller1: controller1,
                      controller2: controller2,
                      controller3: controller3,
                    ),
                  ),
                  BlocBuilder<RemoteSaveVehicleDetailsBloc,
                      RemoteSaveVehicleDetailsState>(
                    builder: (context, state) {
                      if (state is SaveVehicleDetailsValidation) {
                        context
                            .read<RemoteGetVehicleDetailsBloc>()
                            .add(const getVehicleDetails());
                        context
                            .read<RemoteSaveVehicleDetailsBloc>()
                            .add(SaveVehicleDetailsEvent());
                        return Text(state.message);
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(AppLocalizations.of(context)!.
              setDef),//
              const SizedBox(width: 185),
              SwitchExample(
                // defaultValue: saveVehDetailsBloc.isprimary == 0 ? false : true,
                  defaultValue:selectedVehicleIndex != -1 && widget.vehicleDetailsApiResponse?.vehicles[selectedVehicleIndex].isPrimary == 1 ? true : false,

                  onChanged: (value) {
                    print(value);
                    context
                        .read<RemoteSaveVehicleDetailsBloc>()
                        .add(OnChangeIsPrimary(value ? 1 : 0));
                  }),
            ],
          ),
          const SizedBox(height: 10),
          Column(
            children: [
              const SizedBox(height: 10),
              Text(AppLocalizations.of(context)!.
              own),//
              const SizedBox(height: 10),
              ToggleSwitch(
                initialLabelIndex: saveVehDetailsBloc.isowner,
                minWidth: 90.0,
                cornerRadius: 20.0,
                activeBgColors: const [
                  [green],
                  [green]
                ],
                activeFgColor: booking_white,
                inactiveBgColor: booking_grey,
                inactiveFgColor: booking_white,
                totalSwitches: 2,
                labels:  [AppLocalizations.of(context)!.
                smallNo, AppLocalizations.of(context)!.
                smallYes],//
                radiusStyle: true,
                onToggle: (index) {
                  context
                      .read<RemoteSaveVehicleDetailsBloc>()
                      .add(OnChangeisOwner(index == 0 ? 1 : 0));
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ],
      ),

    );
  }
}
