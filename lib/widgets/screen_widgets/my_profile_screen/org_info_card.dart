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
              padding: const EdgeInsets.fromLTRB(20, 10, 50, 10),
              child: const Row(
                children: <Widget>[
                  Text('Organisation Info'),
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
            ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.deepPurple),
              title: const Text('Elvicto Technologies'),
              subtitle: const Text('bebialen@gmail.com'),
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
                  'verified',
                  style: TextStyle(color: Colors.white), // Text color
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 70),
                  child: const Text('Empid:123'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
