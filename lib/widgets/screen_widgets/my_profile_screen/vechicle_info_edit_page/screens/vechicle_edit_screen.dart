import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import 'package:winpark/blocks/vehicle_details_delete/vehicledetailsdelete_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/swich.dart';
import '../../../../../models/get_vehicledetails_model.dart';
import '../widgets/drop_down.dart';
import '../widgets/vehicle_number_textfield.dart';

class ChangeVehicleDetailsWidget extends StatefulWidget {
  final VehicleResponse? vehicleDetailsApiResponse;
  ChangeVehicleDetailsWidget({Key? key, this.vehicleDetailsApiResponse})
      : super(key: key);
  @override
  _ChangeVehicleDetailsWidgetState createState() =>
      _ChangeVehicleDetailsWidgetState();
}

class _ChangeVehicleDetailsWidgetState
    extends State<ChangeVehicleDetailsWidget> {
  int selectedVehicleIndex = -1; // Initialize with -1 to indicate no selection
  bool showBottomWidget = false;
  String? selectedVehicleType;
  String? selectedVehicleSegment;
  String? initialControllerText1;
  String? initialControllerText2;
  String? initialControllerText3;
  bool switchValue = false;

  @override
  Widget build(BuildContext context) {
    return Column(

      children: [
        SizedBox(height: 5,),
        Center(child: Text("Select a vehicle to Edit")),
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

                      SizedBox(height: 5,),
                      GFButton(
                        onPressed: () {

                          context.read<RemoteDeleteVehicleDetailsBloc>().add(OnChangeId(vehicle.id));

                          // print(vehicle.id);
                          setState(() {


                            showBottomWidget=true;
                            if (selectedVehicleIndex == index) {
                              showBottomWidget = !showBottomWidget;
                              selectedVehicleIndex = index;

                              // If the button is already selected, just toggle the widget visibility
                            } else {
                              // If a different button is selected, update the selection and show the widget
                              initialControllerText1 =
                                  vehicle.vehicleNo?.substring(0, 4);
                              initialControllerText2 =
                                  vehicle.vehicleNo?.substring(4, 5);
                              initialControllerText3 =
                                  vehicle.vehicleNo?.substring(5);

                              selectedVehicleIndex = index;
                              // showBottomWidget = !showBottomWidget;
                            }
                          });
                        },
                        text: vehicle.vehicleNo ?? '',
                        shape: GFButtonShape.pills,
                        type: GFButtonType.solid,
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
                setState(() {
                  initialControllerText1='';
                  initialControllerText2='';
                  initialControllerText3 = '';

                  // selectedVehicleIndex = -1;
                  showBottomWidget = !showBottomWidget;
                  showBottomWidget = true;
                  // Handle logic for adding new vehicle
                });

                // Toggle the bottom widget visibility when the add button is pressed
                // showBottomWidget = !showBottomWidget;
              },
              icon: const Icon(Icons.add),
            ),
            const Text('Click here to add new vehicle')
          ],
        ),
        if (showBottomWidget) buildBottomWidget(),
      ],
    );
  }

  Widget buildBottomWidget() {
    var vehicle_type = ['Select a vehicle Type','Car'];
    var vehicle_segment = [
      'Select Vehicle Segment',
      'Hatchback',
      'SUV',
      'undefined',
      'Sedan'
    ];

    TextEditingController controller1 = TextEditingController(text: initialControllerText1);
    TextEditingController controller2 = TextEditingController(text: initialControllerText2);
    TextEditingController controller3 = TextEditingController(text: initialControllerText3);

    return Column(
      children: [
        // SizedBox(height: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text('Vehicle Number'),
            // SizedBox(height: 10),

            // Dropdown for vehicle type
            RoundedDropdownField(
              items: vehicle_type,
              value: vehicle_type[1],
              labelText: 'Vehicle Type',
              hintText: 'Select',
              onChanged: (newValue) {

                print("setting veh no$newValue");
                context.read<RemoteSaveVehicleDetailsBloc>()
                    .add(OnChangeVehType(newValue));
                setState(() {
                  selectedVehicleType = newValue;
                });
              },
            ),

            // Dropdown for vehicle segment
            RoundedDropdownField(
              items: vehicle_segment,
              value: vehicle_segment[1],
              labelText: 'Segment',
              hintText: 'Select',
              onChanged: (newValue) {
                context
                    .read<RemoteSaveVehicleDetailsBloc>()
                    .add(OnChangeSegment(newValue));
                setState(() {
                  selectedVehicleSegment = newValue;
                });
              },
            ),

            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.fromLTRB(15, 0, 80, 0),
              child: VehicleNumberTextField(
                controller1: controller1,
                controller2: controller2,
                controller3: controller3,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 30,
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Set As Default'),
            const SizedBox(
              width: 185,
            ),
            SwitchExample(defaultValue: switchValue),
          ],
        ),
        const SizedBox(height: 10),
        Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            const Text('Are You the Owner?'),
            const SizedBox(
              height: 10,
            ),
            ToggleSwitch(
              minWidth: 90.0,
              cornerRadius: 20.0,
              activeBgColors: [
                [green],
                [green]
              ],
              activeFgColor:booking_white,
              inactiveBgColor: booking_grey,
              inactiveFgColor: booking_white,
              totalSwitches: 2,
              labels: ['Yes', 'No'],
              radiusStyle: true,
              onToggle: (index) {
                print('switched to: $index');
                context
                    .read<RemoteSaveVehicleDetailsBloc>()
                    .add(OnChangeisOwner(index == 0 ? 1 : 0));
              },
            ),
            const SizedBox(
              height: 10,
            ),
              // ElevatedButton(
              //     onPressed: () {
              //       // String concatenatedText =
              //       //     '${controller1.text}${controller2.text}${controller3.text}';
              //       // if (selectedVehicleType != null &&
              //       //     selectedVehicleSegment != null) {
              //         context.read<RemoteSaveVehicleDetailsBloc>().add(
              //             SaveVehicleDetailsEvent());
              //       // }
              //     },
              //     child: const Text('Save'))
          ],
        )
      ],
    );
  }
}
