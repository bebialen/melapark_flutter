import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'package:winpark/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/widgets/screen_widgets/buttons/default_pillbutton.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/vechicle_info_edit_page/screens/vechicle_edit_screen.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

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
          surfaceTintColor: Theme.of(context).cardTheme.color,
        color: Theme.of(context).cardTheme.color,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: Row(
                children: <Widget>[
                  Text(AppLocalizations.of(context)!.vehicleInfo, style: TextStyle(fontFamily: 'Segoe UI',),),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 35, vertical: 0),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: ElevatedButton(

                      onPressed: () async {
                        // Navigate to the ProfileEditWidget page
                        final bool? result = await context.pushNamed(RouterPath.editVehicle);
                        if (result ?? false) {
                          context
                              .read<RemoteGetProfileDetailsBloc>()
                              .add(const getProfileDetails());
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        surfaceTintColor:Theme.of(context).cardTheme.color,
                        backgroundColor: Theme.of(context).cardTheme.color,
                        padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            'assets/images/edit_pencil.png',
                            width: 20, // Adjust width as needed
                            height: 20, // Adjust height as needed
                          ),
                          SizedBox(width: 0), // Adjust spacing as needed
                          // Text('Edit Profile'),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Display list of vehicle numbers
            Column(
              children: vehicles.map((vehicle) {
                return ListTile(
                  leading: CircleAvatar(
                    maxRadius: 25,
                    backgroundColor: lighticon,
                    child: Padding(
                      padding: const EdgeInsets.all(
                          8.0), // Adjust the padding as needed
                      child: ImageIcon(
                        AssetImage(vehicle.vehicleType == 'Bike'
                            ? 'assets/images/icon_bike_new.png'
                            : 'assets/images/icon_car_new.png'),
                        color: Theme.of(context).primaryColorDark,
                      ),
                    ),
                  ),
                  title: Text(
                    vehicle.vehicleNo?.toUpperCase() ?? "",
                    style: TextStyle(
                        fontFamily:
                        'Montserrat-Regular',
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w500),
                  ),
                  trailing: vehicle.isPrimary == 1 ? DefaultPillButton() : null,
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
