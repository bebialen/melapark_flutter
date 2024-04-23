import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

const Color booking_green = Color(0xFF3E7C0F);
const Color booking_white = Color(0xFFFFFFFF);

List<Widget> booking = <Widget>[
  Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 5),
    child: const Text(
      'Book Now',
      style: TextStyle(fontSize: 15),
    ),
  ),
  Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 5),
    child: const Text(
      'Book Later',
      style: TextStyle(fontSize: 15),
    ),
  ),
];

class ToggleButtonsSample extends StatefulWidget {
  const ToggleButtonsSample({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<ToggleButtonsSample> createState() => _ToggleButtonsSampleState();
}

class _ToggleButtonsSampleState extends State<ToggleButtonsSample> {
  final List<bool> _selectedBooking = <bool>[true, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: booking_green),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ToggleButtons(
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    onPressed: (int index) {
                      setState(() {
                        for (int i = 0; i < _selectedBooking.length; i++) {
                          _selectedBooking[i] = i == index;
                        }
                      });
                    },
                    selectedColor: booking_white,
                    fillColor: booking_green,
                    isSelected: _selectedBooking,
                    children: booking,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
