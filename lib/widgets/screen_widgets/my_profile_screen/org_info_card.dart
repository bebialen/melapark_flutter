import 'package:flutter/material.dart';
import '../EditOrgDetailsWidget.dart';
import '../my_profile_screen/colours.dart';

class OrgInfoCard extends StatelessWidget {
  final String organisationName;
  final String email;
  final String employeeId;

  const OrgInfoCard({
    Key? key,
    required this.organisationName,
    required this.email,
    required this.employeeId,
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
                  const Text('Organisation Info'),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 0),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => EditOrgDetailsWidget()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    icon: Icon(Icons.edit, size: 20),
                    label: SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            ListTile(
              leading: CircleAvatar(backgroundColor: Colors.deepPurple),
              title: Text(organisationName),
              subtitle: Text(email),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green, // Assuming green color
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.lightGreen), // Assuming light green color
                ),
                child: Text(
                  'verified',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 70),
                  child: Text(employeeId),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
