import 'package:flutter/material.dart';
import 'package:winpark/widgets/screen_widgets/my_profile_screen/colours.dart';

class VehicleInfoCard extends StatelessWidget {
  const VehicleInfoCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: const Row(
                children: <Widget>[
                  Text('Vehicle Info'),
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
                    icon: const Icon(Icons.edit, size: 20),
                    label: const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
            const ListTile(
              leading: CircleAvatar(backgroundColor: Colors.green),
              title: Text('TN75X1000'),
              subtitle: Text('TN744440'),
            ),
            const ListTile(
              leading: CircleAvatar(backgroundColor: Colors.green),
              title: Text('TN75X1000'),
              subtitle: Text('TN744440'),
            ),
            ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.green),
              title: const Text('TN75X1000'),
              subtitle: const Text('TN744440'),
              trailing: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: green_sm,
                  borderRadius: BorderRadius.circular(
                      20), // Adjust the radius for pill shape
                  border: Border.all(color: green_lg), // Add border color
                ),
                child: const Text(
                  'default',
                  style: TextStyle(color: Colors.white), // Text color
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
