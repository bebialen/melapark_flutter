import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/widgets/screen_widgets/buttons/default_pillbutton.dart';

import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/router_constants.dart';
import '../../../features/auth/presentation/pages/terms_conditions_accept_screen.dart';
import '../../../features/widgets/booknow_widgets/togglebuttonbooking.dart';
import 'package:intl/intl.dart';

import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'booklater_datetime_widget.dart';
import 'booknow_timeduration_widget.dart';
import 'bottomAppBar_widget.dart';

class BookingPage extends StatefulWidget {
  final Organization organization;

  BookingPage({Key? key, required this.organization}) : super(key: key);

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  // State variables to track whether "Book Now" and "Book Later" buttons are clicked
  bool isBookNowClicked = true;
  bool isBookLaterClicked = false;
  bool _isChecked = false;
  int index = 0;
  int selectedIndex = 0;

  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.organization.orgname.toString()),
      body: Container(
        color: background_offwhite,
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.start, // Optional: vertically align to center
          crossAxisAlignment:
              CrossAxisAlignment.center, // Align children to center
          children: [
            Center(
              child: ToggleButtonsSample(
                onIndexChanged: (index) {
                  print('Selected index: $index');

                  setState(() {
                    isBookLaterClicked = index == 0;
                    isBookLaterClicked = index == 1;
                    selectedIndex = index;
                  });
                },
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Select Vehicle to Park'),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: booking_green, // Assuming green color
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: booking_green), // Assuming light green color
                  ),
                  child: Text(
                    'kl 04 AD 5522',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            // Add the conditionally rendered Text widget here
            Padding(
              padding: EdgeInsets.zero,
              child: buildConditionalWidget(selectedIndex),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Checkbox(
                  value: _isChecked,
                  activeColor: booking_green,
                  onChanged: (value) {
                    setState(() {
                      _isChecked = value!;
                    });
                  },
                ),
                const Text(
                  'I agree to the ',
                  style: TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 11,
                      fontWeight: FontWeight.w500),
                ),
                GestureDetector(
                  onTap: () {
                    context.go(
                        '${RouterPath.termsConfirm}/${RouterPath.termsNConditions}');
                  },
                  child: const Text(
                    'terms and conditions',
                    style: TextStyle(
                      color: booking_green,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
        bottomNavigationBar: BottomAppBarWidget(),
    );

  }
}

Widget buildConditionalWidget(int index) {
  if (index == 0) {
    DateTime today = DateTime.now(); // Calculate today's date
    String formattedToday = DateFormat('dd-MM-yyyy h:mm a').format(today);
    // Convert today's date to formatted string
    // Render TimeAndDurationWidget if index is 0
    print('bookingpagescreen :${formattedToday}');
    return TimeAndDurationWidget(
      date: formattedToday,
    );
  } else {
    // Render DefaultPillButton otherwise
    return DateTimeWidget();
  }
}
