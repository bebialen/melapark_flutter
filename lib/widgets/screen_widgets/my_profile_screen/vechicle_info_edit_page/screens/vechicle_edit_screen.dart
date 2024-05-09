import 'package:flutter/material.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/drop_down.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/pillselection.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/toggle_button.dart';
import '../../../../../core/constants/text_constants.dart';
import '../../../../../models/GetProfileDetails.dart';

import '../../../../../models/get_vehicledetails_model.dart';
import '../widgets/drop_down.dart';
import '../widgets/swich.dart';
import '../widgets/vehicle_number_textfield.dart';

class ChangeVehicleDetailsWidget extends StatefulWidget {
  final VehicleResponse? vehicleDetailsApiResponse;
  ChangeVehicleDetailsWidget({Key? key, this.vehicleDetailsApiResponse})
      : super(key: key);
  @override
  _ChangeVehicleDetailsWidgetState createState() =>
      _ChangeVehicleDetailsWidgetState();
}

class _ChangeVehicleDetailsWidgetState extends State<ChangeVehicleDetailsWidget> {
  int selectedVehicleIndex = -1; // Initialize with -1 to indicate no selection
  bool showBottomWidget = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              widget.vehicleDetailsApiResponse!.vehicles.length,
                  (index) {
                final vehicle = widget.vehicleDetailsApiResponse!.vehicles[index];
                return Padding(
                  padding: EdgeInsets.only(right: 8.0, left: 2), // Adjust the right padding as needed
                  child: Column(
                    children: [
                      GFButton(
                        onPressed: () {
                          setState(() {
                            if (selectedVehicleIndex == index) {
                              // If the button is already selected, just toggle the widget visibility
                              showBottomWidget = !showBottomWidget;
                            } else {
                              // If a different button is selected, update the selection and show the widget
                              selectedVehicleIndex = index;
                              showBottomWidget = true;
                            }
                          });
                        },
                        text: vehicle.vehicleNo ?? '',
                        shape: GFButtonShape.pills,
                        type: GFButtonType.outline,
                        color: selectedVehicleIndex == index
                            ? Colors.green
                            : Colors.grey, // Change color based on selection
                      ),
                    ],
                  ),
                );
              },
            ),
          )

        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  selectedVehicleIndex = -1;
                  // showBottomWidget = false;
                  // Handle logic for adding new vehicle
                });

                // Toggle the bottom widget visibility when the add button is pressed
                // showBottomWidget = !showBottomWidget;
              },
              icon: Icon(Icons.add),
            ),
            Text(addVehicle)
          ],
        ),
        if (showBottomWidget) buildBottomWidget(),
      ],
    );
  }
  Widget buildBottomWidget() {
    var vehicle_type = ['bike', 'auto', 'Car'];
    var vehicle_segment = [ 'Hatchback', 'SUV', 'undefined','Sedan',];

    var vehicles = widget.vehicleDetailsApiResponse?.vehicles[selectedVehicleIndex];
    // Initialize selected values with null
    String? selectedVehicleType;
    String? selectedVehicleSegment;

    // Check for selected vehicle type
    for (String vehicleType in vehicle_type) {
      if (vehicles?.vehicleType == vehicleType) {
        selectedVehicleType = vehicleType;
        break;
      }
    }

    // Check for selected vehicle segment
    for (String vehicleSegment in vehicle_segment) {
      if (vehicles?.segment == vehicleSegment) {
        selectedVehicleSegment = vehicleSegment;
        break;
      }
    }
    TextEditingController controller1 = TextEditingController(text: vehicles?.vehicleNo?.substring(0, 4));
    TextEditingController controller2 = TextEditingController(text: vehicles?.vehicleNo?.substring(4, 5));
    TextEditingController controller3 = TextEditingController(text: vehicles?.vehicleNo?.substring(6));

    return Column(
      children: [

        RoundedDropdownField(items: [smallYes,smallNo]),
        SizedBox(height:10),
        RoundedDropdownField(items: []),
        SizedBox(height: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text('Vehicle Number'),
            SizedBox(height: 10),

            // Dropdown for vehicle type
            RoundedDropdownField(
              items: vehicle_type,
              value: selectedVehicleType,
              labelText: 'Vehicle Type',
              hintText: 'Select',
              onChanged: (newValue) {
                setState(() {
                  selectedVehicleType = newValue;
                });
              },
            ),

            // Dropdown for vehicle segment
            RoundedDropdownField(
              items: vehicle_segment,
              value: selectedVehicleSegment,
              labelText: 'Segment',
              hintText: 'Select',
              onChanged: (newValue) {
                setState(() {
                  selectedVehicleSegment = newValue;
                });
              },
            ),

            SizedBox(height: 30),
            VehicleNumberTextField(

              controller1: controller1,
              controller2: controller2,
              controller3: controller3,
            ),


            Text(vehicleNumber),
            SizedBox(height: 10,),
            // VehicleNumberTextField(),

          ],
        ),


        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Set As Default'),
            SwitchExample(defaultValue: vehicles?.isPrimary == 1 ? true : false),

          ],
        ),
        SizedBox(height: 10),
        // Toggle switch for indicating whether the user is the owner
        Column(
          children: [
            Text('Are You the Owner?'),
            ToggleSwitch(
              minWidth: 90.0,

              cornerRadius: 20.0,
              activeBgColors: [[Colors.green[800]!], [Colors.green[800]!]],
              activeFgColor: Colors.white,
              initialLabelIndex: vehicles?.isPrimary ==1 ? 1 : 0,

              inactiveBgColor: Colors.grey,
              inactiveFgColor: Colors.white,
              totalSwitches: 2,
              labels: ['Yes', 'No'],
              radiusStyle: true,
              onToggle: (index) {
                print('switched to: $index');
              },
            ),
          ],
        )
      ],
    );
  }
}
