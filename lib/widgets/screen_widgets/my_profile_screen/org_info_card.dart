import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/core/constants/router_constants.dart';
import '../../../core/constants/text_constants.dart';
import '../EditOrgDetailsWidget.dart';
import '../my_profile_screen/colours.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/widgets/screen_widgets/buttons/pill_button.dart';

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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: Row(
                children: <Widget>[
                  const Text(orgInfo),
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
                      context.pushNamed(RouterPath.orgDetails);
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
            Column(
              children: organizations.map((organization) {
                return ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.deepPurple),
                  title: Text(organization.orgName ?? ""),
                  subtitle: Text(organization.email ?? ""),
                  trailing:
                      organization.status == 1 ? VerifiedPillButton() : null,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
