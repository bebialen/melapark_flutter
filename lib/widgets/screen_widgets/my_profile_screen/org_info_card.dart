import 'package:flutter/material.dart';
import 'colours.dart';

class OrgInfoCard extends StatelessWidget {
  const OrgInfoCard({Key? key}) : super(key: key);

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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 0),
                  child: ElevatedButton.icon(
                    onPressed: () {},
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
              title: Text('Elvicto Technologies'),
              subtitle: Text('bebialen@gmail.com'),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: green_sm,
                  borderRadius: BorderRadius.circular(
                      20), // Adjust the radius for pill shape
                  border: Border.all(color: green_lg), // Add border color
                ),
                child: Text(
                  'verified',
                  style: TextStyle(color: Colors.white), // Text color
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 70),
                  child: Text('Empid:123'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
