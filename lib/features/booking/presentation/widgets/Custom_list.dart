import 'package:flutter/material.dart';
import 'package:winpark/features/booking/domain/entities/bookings.dart';

const space_md = SizedBox(height: 15);
const green_lg = Color(0xFF3E7C0F);

const black_md = Color.fromARGB(255, 0, 0, 0); // Define black color

class BookingListWidget extends StatelessWidget {
  final List<BookingsEntity> bookings;

  const BookingListWidget({Key? key, required this.bookings}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 12, right: 12, top: 71),
      child: ListView.builder(
        itemBuilder: (context, index) {
          return Center(
            child: Card(
              child: Stack(
                children: <Widget>[
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: <Widget>[
                      ListTile(
                        contentPadding: const EdgeInsets.fromLTRB(10, 5, 5, 11),
                        title: Text(
                          bookings[index].parkingLotName ?? "",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: black_md,
                          ),
                        ),
                        subtitle: Text(bookings[index].locationName ?? ""),
                        
                        
                        
                        
                      ),
                      space_md,
                    ],
                  ),
                  Positioned(
                    bottom: 10,
                    left: 12,
                    child: Row(
                      children: [
                        Icon(Icons.access_time_filled, size: 12, color: green_lg),
                        const SizedBox(width: 4),
                        Text((bookings[index].startDate ?? "")+(' - '), style: TextStyle(color: green_lg,fontSize: 12)),
                        Text(bookings[index].endDate ?? "", style: TextStyle(color: green_lg, fontSize: 12)),
                        
                      ],
                    ),
                  ),
                  Positioned(
                    top:25,
                    right: 130 ,
                    child:  Text('Slot no',)
                    ),
                  Positioned(
                    bottom: 7,
                    right: 12,
                    child: Container(
                    
                          width: 90, // Set the width of the container
                          height: 90, // Set the height of the container
                          child: Center(child: IconButton(
                            icon: Image.asset(
                              "assets/icons/bb_btn_icon.png",
                              width: 90,
                              height: 90,
                            ),
                            onPressed: () {},
                          ),),
                        ),)
                ],
              ),
            ),
          );
        },
        itemCount: bookings.length,
      ),
    );
  }
}
