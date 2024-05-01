import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/drop_down.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/pillselection.dart';
import '../../../../../models/get_vehicledetails_model.dart';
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

class _ChangeVehicleDetailsWidgetState
    extends State<ChangeVehicleDetailsWidget> {
  bool showBottomWidget = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: widget.vehicleDetailsApiResponse!.vehicles.map((vehicle) {
              return GFButton(
                onPressed: (){

                },
                text: vehicle.vehicleNo ?? '',
                shape: GFButtonShape.pills,
                type: GFButtonType.outline,
                color: Colors.green,

              );
              return PillSelector(
                text: vehicle.vehicleNo ?? '',
              );
            }).toList(),
          ),

        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  showBottomWidget = !showBottomWidget;
                });
              },
              icon: Icon(Icons.add),
            ),
            Text('Click here to add new vehicle')
          ],
        ),
        if (showBottomWidget) BottomWidget(),
      ],
    );
  }
}

class BottomWidget extends StatelessWidget {
  const BottomWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // List <String>vehicleType = ['select an option', 'Car', ];
    return Column(
      children: [
      RoundedDropdownField(
      hintText: 'Select',
      value: null,
      items: ['select an option', 'Car', ],
      onChanged: (value) {
        print('Selected value: $value');
      },
    ),


        RoundedDropdownField(items:[]),
        SizedBox(height:10),
        SizedBox(height: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Vehicle Number'),
            SizedBox(height: 10,),
            VehicleNumberTextField(),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:[
            Text('Set As Default'),
            SwitchExample(),
          ]
        ),
        SizedBox(height:10),
        // Here, default theme colors are used for activeBgColor, activeFgColor, inactiveBgColor and inactiveFgColor
        Column(
          children: [
            Text('Are You the Owner?'),
            ToggleSwitch(
              minWidth: 90.0,
              cornerRadius: 20.0,
              activeBgColors: [[Colors.green[800]!], [Colors.red[800]!]],
              activeFgColor: Colors.white,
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







