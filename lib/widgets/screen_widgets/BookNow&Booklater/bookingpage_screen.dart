import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_bloc.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_state.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/pre_book_details.dart';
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
  final String parkingSpaceId;

  const BookingPage(
      {Key? key, required this.organization, required this.parkingSpaceId})
      : super(key: key);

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
  Vehicle? _selectedVehicle;
  DateTime? _selectedTime = DateTime.now();
  DateTime? _selectedDate = DateTime.now();

  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.organization.orgname.toString()),
      body: SingleChildScrollView(
        child: Container(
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
              const Padding(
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
                padding: const EdgeInsets.only(left: 20),
                child: BlocBuilder<PrebookDetailsBloc, PrebookDetailsState>(
                  builder: (_, state) {
                    if (state is PrebookDetailsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is PrebookDetailsError) {
                      return const Center(child: Icon(Icons.refresh));
                    }
                    if (state is PrebookDetailsDone) {
                      _selectedVehicle ??= state
                          .preBookDetailsApiResponse!.vehicleDetails
                          .firstWhere((vehicle) => vehicle == 1,
                              orElse: () => state.preBookDetailsApiResponse!
                                  .vehicleDetails.first);
                      return SizedBox(
                        height:
                            50, // Set a fixed height to limit the height of the ListView
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: state
                              .preBookDetailsApiResponse!.vehicleDetails
                              .map((vehicleDetail) {
                            bool isSelected =
                                _selectedVehicle?.id == vehicleDetail.id;
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  _selectedVehicle = vehicleDetail;
                                });
                              },
                              child: Center(
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? booking_green
                                        : background_offwhite, // Assuming green color
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: isSelected
                                            ? booking_green
                                            : booking_offgrey), // Assuming light green color
                                  ),
                                  child: Text(
                                    vehicleDetail
                                        .vehicleNo, // You may replace this with vehicle detail text
                                    style: TextStyle(
                                        color: isSelected
                                            ? background_offwhite
                                            : booking_green,
                                        fontSize: 16),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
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

              _selectedTime == null
                  ? Text('Booking is not allowed for the selected time period')
                  : Row(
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
      ),
      bottomNavigationBar:
          _selectedTime == null ? SizedBox() : BottomAppBarWidget(),
    );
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
      return DateTimeWidget(
          onDateChanged: (selectedDate) {
            setState(() {
              _selectedDate = selectedDate;
            });
          },
          onChanged: (selectedTime) {
            setState(() {
              _selectedTime = selectedTime;
            });
          },
          selectedTime: combineDateTime(_selectedDate, _selectedTime));
    }
  }

  DateTime? combineDateTime(DateTime? selectedDate, DateTime? selectedTime) {
    // Extract year, month, and day from selectedDate
    if (selectedDate == null || selectedTime == null) return null;
    int year = selectedDate!.year;
    int month = selectedDate.month;
    int day = selectedDate.day;

    // Extract hour and minute from selectedTime
    int hour = selectedTime!.hour;
    int minute = selectedTime.minute;

    // Create a new DateTime object with the extracted values
    return DateTime(year, month, day, hour, minute);
  }
}
