import 'package:flutter/material.dart';
import 'package:winpark/features/booking/domain/entities/parkingspace.dart';

class ParkingspaceWidget extends StatelessWidget {
  final ParkingspaceEntity? parkingspace;

  const ParkingspaceWidget({
    Key? key,
    this.parkingspace,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return parkingspace != null
        ?
    Container(
      padding: EdgeInsets.all(12.0), // Adjust padding as needed
      margin: EdgeInsets.fromLTRB(16,16,16,16), // Adjust margin as needed
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey, // Adjust border color as needed
        ),
        borderRadius: BorderRadius.circular(8), // Adjust border radius as needed
      ),
      child: ListTile(
        title: Text('${parkingspace!.orgname}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4), // Adjust spacing as needed
            Text("Location: ${parkingspace!.location}"),
            SizedBox(height: 4), // Adjust spacing as needed
            Text("Vehicle Type: ${parkingspace!.vehicletype}"),
            SizedBox(height: 4), // Adjust spacing as needed
            Text("Count: ${parkingspace!.count}"),
            SizedBox(height: 4), // Adjust spacing as needed
            Text("Distance: ${parkingspace!.distanceinkm}"),
            SizedBox(height: 4), // Adjust spacing as needed
            Text("Availability: ${parkingspace!.availability}"),
            SizedBox(height: 4), // Adjust spacing as needed
            Text("Phone: ${parkingspace!.phone}"),
          ],
        ),
      ),
    )
        : SizedBox(); // Return an empty SizedBox if parkingspace is null
  }
}
