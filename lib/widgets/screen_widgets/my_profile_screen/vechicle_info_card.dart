import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/widgets/screen_widgets/buttons/default_pillbutton.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';

import '../../../core/constants/text_constants.dart';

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
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: const Row(
                children: <Widget>[
                  Text(vehicleInfo),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to the VehicleInfoEditWidget using GoRouter
                      context.pushNamed(RouterPath.editVehicle);
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Icon(Icons.edit),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Display list of vehicle numbers
            Column(
              children: vehicles.map((vehicle) {
                return ListTile(
                  leading: const CircleAvatar(backgroundColor: Colors.green),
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
