import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/router_constants.dart';
import '../../../core/constants/text_constants.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/buttons/pill_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OrgInfoCard extends StatelessWidget {
  final List<Organization> organizations;

  const OrgInfoCard({
    Key? key,
    required this.organizations,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
          surfaceTintColor: Theme.of(context).cardTheme.color,
        color: Theme.of(context).cardTheme.color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15), // Adjust the radius here
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(15), // Match the radius here
                ),
              ),
              child: Row(
                children: <Widget>[
                  Text(AppLocalizations.of(context)!.orgInfo,style: TextStyle(
                      fontFamily: "Segoe UI"
                  ), ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 0),
                  child: SizedBox(
                    height: 40,
                    width: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate to the ProfileEditWidget page
                        // context.pushNamed(RouterPath.editVehicle);
                        context.pushNamed(RouterPath.orgDetails);
                      },
                      style: ElevatedButton.styleFrom(
                        surfaceTintColor:Theme.of(context).cardTheme.color,
                        backgroundColor: Theme.of(context).cardTheme.color,
                        padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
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
                          const SizedBox(width: 0), // Adjust spacing as needed
                          // Text('Edit Profile'),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Column(
              children: organizations.map((organization) {
                return ListTile(
                  leading: const CircleAvatar(
                    maxRadius: 30,
                    backgroundColor: lighticon,
                    child: Padding(
                      padding: EdgeInsets.all(8.0), // Adjust the padding as needed
                      child: ImageIcon(
                        AssetImage('assets/images/organization_icon_new.png'),
                        color: booking_green500,
                      ),
                    ),
                  ),
                  title: Text(
                    organization.orgName ?? "",
                    style: TextStyle(

                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.w600,
                        fontFamily: "Segoe UI"
                    ),
                  ),
                  subtitle: Text(
                    organization.email ?? "",
                    style: TextStyle(
                      color: Theme.of(context).secondaryHeaderColor,
                        fontFamily: "Segoe UI"
                    ),
                  ),
                  trailing: organization.status == 1 ? const VerifiedPillButton() : null,
                );
              }).toList(),
            ),
            const SizedBox(
              height: 40,
            )
          ],
        ),
      ),
    );
  }
}