import 'package:flutter/material.dart';
import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/drop_down.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/pillselection.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/widgets/toggle_button.dart';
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
  bool showAdditionalWidgets = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.fromLTRB(10, 10, 10, 5),
        child: Container(
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: SizedBox(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.vehicleDetailsApiResponse?.vehicles.length ?? 0,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: PillSelector(text: widget.vehicleDetailsApiResponse?.vehicles[index].vehicleNo??'',),
                      );
                    },
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    showAdditionalWidgets = !showAdditionalWidgets;
                  });
                },
                icon: Icon(Icons.add),
              ),
              SizedBox(height: 20),
              if (showAdditionalWidgets) ...[
                RoundedDropdownField(items: ['hello', 'hii']),
                SizedBox(height: 20),
                VehicleNumberTextField(),
                SizedBox(height: 50),
                CustomToggleButton(isGreenToggle: true, text: 'yes')
              ],
            ],
          ),
        ),
      ),
    );
  }
}
