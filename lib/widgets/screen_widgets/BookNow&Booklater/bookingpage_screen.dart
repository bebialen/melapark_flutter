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

import '../../../blocks/prebook_detials/prebook_details_event.dart';
import '../../../core/common_utils.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/router_constants.dart';
import '../../../core/constants/text_constants.dart';
import '../../../features/auth/presentation/pages/terms_conditions_accept_screen.dart';
import '../../../features/widgets/booknow_widgets/togglebuttonbooking.dart';
import 'package:intl/intl.dart';

import '../../../models/pre_book_details.dart';
import '../../../models/pre_book_details.dart';
import '../../../usecases/gte_prebook_details.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'booklater_datetime_widget.dart';
import 'booknow_timeduration_widget.dart';
import 'bottomAppBar_widget.dart';
import 'package:winpark/injection_container.dart';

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
  bool _isChecked = false;
  int index = 0;
  int selectedIndex = 0;
  Vehicle? _selectedVehicle;
  DateTime? _selectedTime = getNearestFutureMultipleOfFifteen(DateTime.now());
  DateTime? _selectedDate = DateTime.now();
  String? selectedUnitPrice;

  void initState() {
    super.initState();

    print('--------initings------');
    // final prebookBloc = BlocProvider.of<PrebookDetailsBloc>(context);
    // prebookBloc.add(const GetPrebookDetails());
    // if(prebookBloc.state.preBookDetailsApiResponse != null) {
    //   setInitialState(prebookBloc.state.preBookDetailsApiResponse);
    // }
  }

  @override
  void dispose() {
    print('--------initings------');
    super.dispose();
    // final prebookBloc = BlocProvider.of<PrebookDetailsBloc>(context);
    // prebookBloc.add(const GetPrebookDetails());
  }

  setInitialState(PreBookDetailsApiResponse? preBookDetailsApiResponse) {
    Vehicle primaryVehicle = preBookDetailsApiResponse!.vehicleDetails
        .firstWhere((element) => element.isPrimary == 1);
    Typedef? typeDef = preBookDetailsApiResponse?.getTariff.details
        .typeDefByVehType(primaryVehicle.vehicleType);
    if (typeDef != null) {
      setState(() {
        selectedUnitPrice = typeDef.unitForInitialDuration.price;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PrebookDetailsBloc>(
      create: (context) => sl()..add(GetPrebookDetails()),
      child: Scaffold(
        appBar: CustomAppBar(title: widget.organization.orgname.toString()),
        body: BlocConsumer<PrebookDetailsBloc, PrebookDetailsState>(
            listener: (_, state) {
          if (state is PrebookDetailsDone) {
            setInitialState(state.preBookDetailsApiResponse);
          }
        }, builder: (_, state) {
          if (state is PrebookDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is PrebookDetailsError) {
            return const Center(child: Icon(Icons.refresh));
          }
          if (state is PrebookDetailsDone) {
            _selectedVehicle ??= state.preBookDetailsApiResponse!.vehicleDetails
                .firstWhere((vehicle) => vehicle == 1,
                    orElse: () =>
                        state.preBookDetailsApiResponse!.vehicleDetails.first);

            return SingleChildScrollView(
              child: Container(
                color: background_offwhite,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment
                      .start, // Optional: vertically align to center
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // Align children to center
                  children: [
                    Center(
                      child: ToggleButtonsSample(
                        onIndexChanged: (index) {
                          setState(() {
                            selectedIndex = index;
                            _selectedTime = getNearestFutureMultipleOfFifteen(DateTime.now());
                          });
                        },
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(selectVehicle),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: SizedBox(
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
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // Add the conditionally rendered Text widget here
                    Padding(
                      padding: EdgeInsets.zero,
                      child: buildConditionalWidget(selectedIndex, state),
                    ),

                    combineDateTime(_selectedDate, _selectedTime)!.isBefore(getNearestFutureMultipleOfFifteen(DateTime.now()))
                        ? Text(
                        bookingDenied)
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
                                iAgree,
                                style: TextStyle(
                                    color: Colors.blueGrey,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500),
                              ),
                              GestureDetector(
                                onTap: () {
                                  context
                                      .pushNamed(RouterPath.termsNConditions);
                                },
                                child: const Text(
                                 tnc,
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
            );
          }

          return SizedBox();
        }),
        bottomNavigationBar: Visibility(visible:!combineDateTime(_selectedDate, _selectedTime)!.isBefore(getNearestFutureMultipleOfFifteen(DateTime.now())),
            child: BottomAppBarWidget(selectedUnitPrice: selectedUnitPrice, onTap: () => showBottomSheet(context))),
      ),
    );
  }

  void showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 200,
          color: Colors.white,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text('Hello from Bottom Sheet!'), //if changed please add to text_constants.dart
                ElevatedButton(
                  onPressed: () {
                    // Close the bottom sheet
                    Navigator.pop(context);
                  },
                  child: Text('Close'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildConditionalWidget(int index, PrebookDetailsState state) {
    List<UnitData> unitDataList = [];
    List<Vehicle>? vehicles = state.preBookDetailsApiResponse?.vehicleDetails;
    String? unitType;

// Get the unitType from the Tariff object
    if (state.preBookDetailsApiResponse?.getTariff != null) {
      unitType = state.preBookDetailsApiResponse?.getTariff.details.unitType;
    }

// Iterate over each Vehicle object
    for (Vehicle vehicle in vehicles!) {
      String vehicleType = vehicle.vehicleType;
      print('Vehicle Type: $vehicleType');

      // Get the Tariff object
      Tariff? tariff = state.preBookDetailsApiResponse?.getTariff;

      // Iterate over each Typedef object
      for (Typedef typeDef in tariff!.details.typeDefs) {
        // Check if the vehType matches the current Vehicle
        if (typeDef.vehType == vehicleType) {
          // Iterate over each Unit object
          for (Unit unit in typeDef.unitValues.units) {
            // Check if the chargingMethod is 'Fixed'
            if (unit.chargingMethod == 'Fixed') {
              String price = unit.price;
              String unitEnd = unit.unitEnd;
              print('Price: $price, Unit End: $unitEnd');

              // Add the unitType to the UnitData instance
              unitDataList.add(UnitData(
                  unitEnd: unitEnd,
                  unitPrice: price,
                  unitType: unitType ?? ''));
            }
          }
        }
      }
    }

    print('########${combineDateTime(_selectedDate, _selectedTime)},${getNearestFutureMultipleOfFifteen(DateTime.now())}');
    return TimeAndDurationWidget(
      status: index == 0 ? 'booknow' : 'booklater',
      showDurationView: combineDateTime(_selectedDate, _selectedTime)!.isAfter(getNearestFutureMultipleOfFifteen(DateTime.now())) ||
          combineDateTime(_selectedDate, _selectedTime)!.isAtSameMomentAs(getNearestFutureMultipleOfFifteen(DateTime.now())),
      onDateChanged: (selectedDate) {
        setState(() {
          _selectedDate = selectedDate;
        });
      },
      unitDataList: unitDataList,
      onUnitPriceSelected: (unitPrice) {
        setState(() {
          print('-------setting selected unit price ${unitPrice}');
          selectedUnitPrice = unitPrice;
        });
      },
      onTimeChanged: (selectedTime) {
        setState(() {
          _selectedTime = selectedTime;
        });
      },
      selectedTime: combineDateTime(_selectedDate, _selectedTime),
    );

    // else {
    //   return DateTimeWidget(
    //     onDateChanged: (selectedDate) {
    //       setState(() {
    //         _selectedDate = selectedDate;
    //       });
    //     },
    //     onChanged: (selectedTime) {
    //       setState(() {
    //         _selectedTime = selectedTime;
    //       });
    //     },
    //     selectedTime: combineDateTime(_selectedDate, _selectedTime),
    //     unitDataList: unitDataList,
    //     onUnitPriceSelected: (unitPrice) {
    //       setState(() {
    //         selectedUnitPrice = unitPrice;
    //       });
    //     },
    //   );
    // }
  }

}

class UnitData {
  final String unitEnd;
  final String unitPrice;
  final String unitType;

  UnitData(
      {required this.unitEnd, required this.unitPrice, required this.unitType});
}
