import 'package:flutter/material.dart';

class VehicleInfoCard extends StatelessWidget {
  final String vehicleNumber;

  const VehicleInfoCard({
    Key? key,
    required this.vehicleNumber,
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
                  const Text('Vehicle Info'),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 0),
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
              leading: CircleAvatar(backgroundColor: Colors.green),
              title: Text(vehicleNumber),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green, // Assuming green color
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.lightGreen), // Assuming light green color
                ),
                child: Text(
                  'default',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
