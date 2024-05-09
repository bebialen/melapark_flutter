import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:getwidget/shape/gf_button_shape.dart';
import 'package:getwidget/types/gf_button_type.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/drop_down.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/pillselection.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/toggle_button.dart';
import '../../../../../core/constants/text_constants.dart';
import '../../../../../models/GetProfileDetails.dart';
import '../../../../../models/get_vehicledetails_model.dart';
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
              // return GFButton(
              //   onPressed: (){},
              //   text: vehicle.vehicleNo ?? '',
              //   shape: GFButtonShape.pills,
              //   type: GFButtonType.outline,
              //   color: Colors.lightBlue,
              // );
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
            Text(addVehicle)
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
    return Column(
      children: [
        RoundedDropdownField(items: [smallYes,smallNo]),
        SizedBox(height:10),
        RoundedDropdownField(items: []),
        SizedBox(height: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(vehicleNumber),
            SizedBox(height: 10,),
            VehicleNumberTextField(),
          ],
        ),
      ],
    );
  }
}
