import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/widgets/screen_widgets/buttons/default_pillbutton.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';

class VehicleInfoCard extends StatelessWidget {
  final List<Vehicle> vehicles;

  const VehicleInfoCard({
    Key? key,
    required this.vehicles,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Column(
          children: <Widget>[
            Container(
              padding: EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: Row(
                children: <Widget>[
                  const Text('Vehicle Info'),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  child: ElevatedButton(
        onPressed: () {
      // Navigate to the VehicleInfoEditWidget using GoRouter
      GoRouter.of(context).go('/editVehicle');
    },

                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Icon(Icons.edit),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            // Display list of vehicle numbers
            Column(
              children: vehicles.map((vehicle) {
                return ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.green),
                  title: Text(vehicle.vehicleNo ?? ""),
                  trailing: vehicle.isPrimary == 1 ? DefaultPillButton() : null,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
