import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:winpark/blocks/getBookingExtendDetail/booking_extend_details_bloc.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_bloc.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_event.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_state.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_bloc.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/models/extend_book_details.dart';
import '../../../blocks/getBookingExtendDetail/booking_extend_details_event.dart';
import '../../../blocks/getBookingExtendDetail/booking_extend_details_state.dart';
import '../../../blocks/payment/booking_started/payment_started_state.dart';
import '../../../blocks/payment/extend_cancel/paymentextend_cancel_bloc.dart';
import '../../../blocks/payment/extend_confirm/paymentextend_confirm_bloc.dart';
import '../../../blocks/payment/extend_confirm/paymentextend_confirm_event.dart';
import '../../../blocks/payment/extend_confirm/paymentextend_confirm_state.dart';
import '../../../blocks/payment/extend_started/paymentextend_started_bloc.dart';
import '../../../blocks/payment/extend_started/paymentextend_started_event.dart';
import '../../../blocks/payment/extend_started/paymentextend_started_state.dart';
import '../../../core/common_utils.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/router_constants.dart';
import '../../../core/constants/text_constants.dart';
import 'package:intl/intl.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import '../BookNow&Booklater/bookingpage_screen.dart';
import '../BookNow&Booklater/booknow_timeduration_widget.dart';
import '../BookNow&Booklater/bottomAppBar_widget.dart';
import 'package:winpark/injection_container.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


enum PaymentType {
  UPI,
  Razorpay,
  Free,
}

class BookingExtendPage extends StatefulWidget {
  final String bookingId;
  final String parkingSpaceName;


  BookingExtendPage(
      {Key? key,
        required this.bookingId, required this.parkingSpaceName})
      : super(key: key) {}

  @override
  _BookingExtendPageState createState() => _BookingExtendPageState();
}

class _BookingExtendPageState extends State<BookingExtendPage>
    with SingleTickerProviderStateMixin {
  bool isBookNowClicked = false;
  bool _isChecked = false;
  int index = 1;
  int selectedIndex = 1;
  bool isExtend=true;
  Vehicle? _selectedVehicle;
  DateTime? _selectedTime =  getNearestFutureMultipleOfFifteen(DateTime.now());
  DateTime? _selectedDate = DateTime.now();
  String? selectedUnitPrice;
  String? _selectedUnitEnd;
  String? _unitType;
  PaymentType? paymentType;
  int? paymentid;
  final Razorpay _razorpay = Razorpay();
  late AnimationController _controller;

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Do something when payment succeeds
    confirmBooking(context, paymentid ?? 0, paymentType,
        response.paymentId ?? "", selectedUnitPrice ?? "");
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    // Do something when payment fails
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
  }

  void onBooking(BuildContext context) async {
    final amount = selectedUnitPrice ?? '';
    final vehid = _selectedVehicle?.id ?? '';
    final bookdate = DateFormat('dd-MM-yyyy').format(_selectedDate!);
    final booktime = DateFormat('h:mm a').format(_selectedTime!);
    final duration = _selectedUnitEnd;
    final durationType = _unitType;
    print('on booking method');
    print('on booking method:  bookingId: ${widget.bookingId} -----duration -${duration}${durationType} ----amount: ${amount}');

    context.read<BookingExtendStartedBloc>().add(PostBookingExtendStarted(widget.bookingId!, duration! + durationType!, amount));
  }

  void onDurationChanged(String selectedUnitEnd, String unitType) {
    setState(() {
      _selectedUnitEnd = selectedUnitEnd;
      _unitType = unitType;
    });
  }

  void initState() {
    super.initState();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);

    _controller = AnimationController(
      duration: const Duration(seconds: 1), // Duration for one rotation
      vsync: this, // This is typically the State object
    )..repeat(); // Repeat the animation indefinitely
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  setInitialState(ExtendBookDetailsApiResponse? extendBookDetailsApiResponse) {
    Vehicle primaryVehicle = extendBookDetailsApiResponse!.vehicleDetails
        .firstWhere((element) => element.isPrimary == 1);
    print('primary vehicle is ${primaryVehicle.vehicleType}');

    Typedef? typeDef = extendBookDetailsApiResponse?.getTariff?.details.typeDefByVehType(primaryVehicle.vehicleType);
    print('typeDef is ${typeDef}');
    if (typeDef != null) {
      setState(() {
        selectedUnitPrice = typeDef.unitForInitialDuration.price;
        _selectedUnitEnd = typeDef.unitForInitialDuration.unitEnd;
        _unitType = extendBookDetailsApiResponse.getTariff?.tariffunit;
        _selectedTime = extendBookDetailsApiResponse.dateRange.getEndDateAsDateTime();
        _selectedDate = extendBookDetailsApiResponse.dateRange.getEndDateAsDateTime();
      });


    }
  }

  void AfterBookingStarted(BuildContext context, String? paymentid) async {}

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ExtendbookDetailsBloc>(
            create: (context) => sl()..add(GetExtendbookDetails(widget.bookingId))),
      ],
      child: Scaffold(
        backgroundColor: background_offwhite,
        appBar: CustomAppBar(
          title: widget.parkingSpaceName.toString(),
          backgroundColor: background_offwhite,
          arrowColor: booking_green,
          titleColor: dimblack,
        ),
        body: BlocConsumer<ExtendbookDetailsBloc, ExtendBookDetailsState>(
            listener: (_, state) {
              if (state is ExtendBookDetailsDone) {
                if (state.extendBookDetailsApiResponse!.vehicleDetails.isNotEmpty) {
                  setInitialState(state.extendBookDetailsApiResponse);
                }
              }else{
                const Center(child: SizedBox());
              }
            }, builder: (_, state) {
          if (state is ExtendBookDetailsLoading) {
            print('im in bloc consumer listener loading');
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ExtendBookDetailsError) {
            print('im in bloc consumer listener Error');
            return const Center(child: Icon(Icons.refresh));
          }
          if (state is ExtendBookDetailsDone) {
            print('im in bloc consumer ExtendBookDetailsDone');

            _selectedVehicle ??= state.extendBookDetailsApiResponse!.vehicleDetails
                .firstWhere((vehicle) => vehicle == 1,
                orElse: () =>
                state.extendBookDetailsApiResponse!.vehicleDetails.first);

            return SingleChildScrollView(
              child: MultiBlocListener(
                listeners: [
                  BlocListener<BookingExtendStartedBloc, BookingExtendStartedState>(
                    listener: (context, state) async {
                      if (state is BookingExtendStartedError) {
                        print('in BookingStartedError --------------${state.bookingExtendStartedApiResponse?.BookingExtendStartedData}');
                      }
                      if (state is BookingExtendStartedLoading) {
                        Icons.refresh;
                      }
                      if (state is BookingExtendStartedDone) {
                        bookingExtendStartedDialog(AppLocalizations.of(context)!.bookingStarted);
                        await Future.delayed(Duration(milliseconds: 200));
                        Navigator.pop(context);
                        if (state.bookingExtendStartedApiResponse?.BookingExtendStartedData != null) {
                          int? paymentId = state.bookingExtendStartedApiResponse?.BookingExtendStartedData?.paymentid;
                          paymentid = paymentId;
                          handleStartedPayment(paymentid ?? 0);
                        } else if(state.bookingExtendStartedApiResponse?.logCode == 5062){
                          overBookingdialogBox(context,AppLocalizations.of(context)!.bookingDuplicate);
                          print('bookingstarted for extend logcode:  ${state.bookingExtendStartedApiResponse?.logCode.toString()}');
                        } else if(state.bookingExtendStartedApiResponse?.logCode == 5063){
                          overBookingdialogBox(context,AppLocalizations.of(context)!.parkingFull);
                        }
                      }
                    },
                  ),
                  BlocListener<BookingExtendConfirmBloc, BookingExtendConfirmState>(
                    listener: (context, state) {
                      if (state is BookingExtendConfirmDone) {
                        print("navigate to ticket");

                        context.pushNamed(RouterPath.ticketPage,
                            queryParameters: {"bookingId": widget.bookingId,"isCancelled":"false"});
                      } else {}
                    },
                  ),
                ],
                child: Container(
                  color: background_offwhite,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                       Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(AppLocalizations.of(context)!.bookedVehicle),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: SizedBox(
                          height: 50,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: state
                                .extendBookDetailsApiResponse!.vehicleDetails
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
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? booking_green
                                          : background_offwhite,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                          color: isSelected
                                              ? booking_green
                                              : booking_offgrey), // Assuming light green color
                                    ),
                                    child: Text(
                                      vehicleDetail.vehicleNo,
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
                        height: 5,
                      ),
                      // Add the conditionally rendered Text widget here
                      Padding(
                        padding: EdgeInsets.zero,
                        child: buildConditionalWidget(selectedIndex, state),
                      ),

                      combineDateTime(_selectedDate, _selectedTime)!.isBefore(
                          getNearestFutureMultipleOfFifteen(DateTime.now()))
                          ?  Text(AppLocalizations.of(context)!.bookingDenied)
                          : Padding(
                        padding: const EdgeInsets.only(left: 7.5),
                        child: Row(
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
                             Text(
                              AppLocalizations.of(context)!.iAgree,
                              style: TextStyle(
                                  color: dimblack,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                    RouterPath.termsNConditions);
                              },
                              child:  Text(
                                AppLocalizations.of(context)!.tnc,
                                style: TextStyle(
                                  color: booking_green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return const SizedBox();
        }),
        bottomNavigationBar: Visibility(
          visible: !combineDateTime(_selectedDate, _selectedTime)!
              .isBefore(getNearestFutureMultipleOfFifteen(DateTime.now())),
          child: BottomAppBarWidget(
            selectedUnitPrice: selectedUnitPrice,
            selectedDate: _selectedDate,
            onTap: () async {
              if (_isChecked == true) {
                if (int.parse(selectedUnitPrice ?? "0") == 0) {
                  paymentType = PaymentType.Free;
                  confirmPay(context);
                } else {
                  Map<String, String> val =
                  await showBottomSheet(context, handleStartedPayment);
                }
              } else {
                showBottomDialog(context);
              }
            },
          ),
        ),
      ),
    );
  }

  void showBottomDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      barrierColor:
      Colors.transparent, // Use a transparent background for the sheet
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Container(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context)
                    .viewInsets
                    .bottom), // Adjust for any keyboard
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(4)),
              color: booking_grey500,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Expanded(
                    child: Text(
                      AppLocalizations.of(context)!.
                      accTnC,
                      style: TextStyle(color: booking_white, fontSize: 13),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child:  Text(
                      AppLocalizations.of(context)!.
                      close,
                      style: TextStyle(color: green_light, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      isScrollControlled:
      true, // Allows the bottom sheet to adjust to the keyboard height
    );
  }

  void confirmPay(BuildContext context) {
    onBooking(context);
  }

  Future showBottomSheet(BuildContext context,
      void Function(int paymentid) handleStartedPayment) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext bottomSheetContext) {
        return Container(
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              color: booking_white),
          height: 120,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        BlocConsumer<BookingExtendStartedBloc, BookingExtendStartedState>(
                          builder: (context, state) {
                            return TextButton(
                              onPressed: () {
                                Navigator.of(context, rootNavigator: true)
                                    .pop();
                                print('bookingid before confirm pay ${widget.bookingId}');
                                paymentType = PaymentType.UPI;
                                confirmPay(context);
                              },
                              child:  Text(
                                AppLocalizations.of(context)!.
                                upi,
                                style: TextStyle(
                                  color: booking_green,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          },
                          listener: (context, state) async {

                            if(state.bookingExtendStartedApiResponse?.logCode == 5062){
                              print('Duplicate booking');
                            }

                            if (state.bookingExtendStartedApiResponse?.BookingExtendStartedData != null) {
                              int? paymentId = state.bookingExtendStartedApiResponse?.BookingExtendStartedData?.paymentid;
                              paymentid = paymentId;
                              context.pop({"paymentId": paymentid, "bookingId": widget.bookingId
                              });
                            }
                            if (state is BookingExtendStartedDone) {
                              bookingExtendStartedDialog(AppLocalizations.of(context)!.bookingStarted);
                              await Future.delayed(Duration(milliseconds: 200));
                              Navigator.pop(context);
                              if (state.bookingExtendStartedApiResponse?.BookingExtendStartedData != null) {
                                int? paymentId = state.bookingExtendStartedApiResponse?.BookingExtendStartedData?.paymentid;
                                paymentid = paymentId;
                                handleStartedPayment(paymentid ?? 0);
                              } else {
                               // overBookingdialogBox();
                              }
                            }
                            else if (state is BookingExtendStartedError) {
                              print('API Error: ${state.error}');
                            } else if (state is BookingExtendStartedLoading) {
                              bookingExtendStartedDialog(AppLocalizations.of(context)!.bookingLoading);
                            } else {
                              //overBookingdialogBox();
                            }
                          },
                        ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          width: 5,
                        ),
                        Container(
                          height: 1,
                          width: MediaQuery.of(context).size.width - 40,
                          color: semiblackshade,
                        ),
                        const SizedBox(
                          width: 5,
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {
                            // print('TicketPageScreen');
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //       builder: (context) => TicketPageScreen()),
                            // );
                            Navigator.of(context).pop();
                            paymentType = PaymentType.Razorpay;
                            confirmPay(context);
                          },
                          child:  Text(
                            AppLocalizations.of(context)!.
                            optPay,
                            style: TextStyle(
                              color: booking_green,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildConditionalWidget(int index, ExtendBookDetailsState state) {
    List<UnitData> unitDataList = [];
    String? unitType;
    if (state.extendBookDetailsApiResponse?.getTariff != null) {
      unitType = state.extendBookDetailsApiResponse?.getTariff?.details.unitType;
    }
    String? selectedVehicleType = _selectedVehicle?.vehicleType;
    Tariff? tariff = state.extendBookDetailsApiResponse?.getTariff;

    if (tariff != null) {
      for (Typedef typeDef in tariff!.details.typeDefs) {
        if (typeDef.vehType == selectedVehicleType) {
          for (Unit unit in typeDef.unitValues.units) {
            if (unit.chargingMethod == 'Fixed') {
              String price = unit.price;
              String unitEnd = unit.unitEnd;
              unitDataList.add(UnitData(
                  unitEnd: unitEnd,
                  unitPrice: price,
                  unitType: unitType ?? ''));
            }
          }
        }
      }
    }

    return TimeAndDurationWidget(
      status: index == 0 ? 'booknow' : 'booklater',
      showDurationView: combineDateTime(_selectedDate, _selectedTime)!
          .isAfter(getNearestFutureMultipleOfFifteen(DateTime.now())) ||
          combineDateTime(_selectedDate, _selectedTime)!.isAtSameMomentAs(
              getNearestFutureMultipleOfFifteen(DateTime.now())),
      onDurationChanged: onDurationChanged,
      onDateChanged: (selectedDate) {
        setState(() {
          _selectedDate = selectedDate;
        });
      },
      unitDataList: unitDataList,
      onUnitPriceSelected: (unitPrice) {
        setState(() {
          selectedUnitPrice = unitPrice;
        });
      },
      onTimeChanged: (selectedTime) {
        setState(() {
          _selectedTime = selectedTime;
        });
      },
      selectedTime: combineDateTime(_selectedDate, _selectedTime),
      isExtend: true,
    );

  }

  void handleStartedPayment(int paymentid) {
    switch (paymentType) {
      case null:
      // TODO: Handle this case.
      case PaymentType.UPI:
      // TODO: Handle this case.
      case PaymentType.Razorpay:
        print("payment thgrough razorpay");
        payThroughRazorPay(context, paymentid, paymentType);
      case PaymentType.Free:
        confirmBooking(context, paymentid, paymentType, "Free", "0");
    }
  }

  void confirmBooking(
      BuildContext context,
      int paymentid,
      PaymentType? paymentType,
      String razorpayid,
      String amount) {
    String getType() {
      switch (paymentType) {
        case null:
          return "";
        case PaymentType.UPI:
          return AppLocalizations.of(context)!.
          upi;
        case PaymentType.Razorpay:
          return AppLocalizations.of(context)!.
      razorpay;
        case PaymentType.Free:
          return AppLocalizations.of(context)!.
      free;
      }
    }
print('bookingid-----${widget.bookingId}------razorpayid:--${razorpayid}------paymentid:--${paymentid.toString()}-------duration:------${AppLocalizations.of(context)!.duration}');
    context.read<BookingExtendConfirmBloc>().add(PostBookingExtendConfirm(
        widget.bookingId, razorpayid, paymentid.toString(), AppLocalizations.of(context)!.duration));
  }

  void payThroughRazorPay(BuildContext context, int paymentid,
      PaymentType? paymentType) {
    var options = {
      'key': razorpayapikey,
      'amount': (double.parse(selectedUnitPrice!) * 100).toInt(),
      'name': 'Winpark',
      'description': 'Pay for parking',
      'prefill': {'contact': '8888888888', 'email': 'test@razorpay.com'}
    };
    _razorpay.open(options);
  }

  void bookingExtendStartedDialog(String BookingMessage) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            padding: EdgeInsets.zero,
            decoration: BoxDecoration(color: Colors.white),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (BuildContext context, Widget? child) {
                          return RotationTransition(
                            turns: _controller,
                            child: Icon(
                              Icons.refresh, // Icon you want to display
                              color: booking_green, // Color of the icon
                              size: 24, // Size of the icon
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        BookingMessage,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                  // Add some space between the icon and text
                ],
              ),
            ),
          ),
        );
      },
    );
  }
/*
  void overExtendBookingdialogBox() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      top: 20.0, left: 20, right: 20, bottom: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Text(
                          'You have a booking already for the same vehicle for the selected period, please check your current bookings.',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: booking_grey500,
                              fontFamily: 'Segoe UI',
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                          maxLines: 3, // Set the maximum number of lines
                          softWrap: true, // Allow text to wrap
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Add space between text and button
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Close the dialog
                      },
                      child: Text(
                        'OK',
                        textAlign: TextAlign.end,
                        style: TextStyle(color: booking_green),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

 */


}


void overBookingdialogBox(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
              0), // Set border radius to 0 for square edges
        ),
        child: Container(
          decoration: BoxDecoration(color: Colors.white),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    top: 20.0, left: 20, right: 20, bottom: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Text(
                        message,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            color: booking_grey500,
                            fontFamily: 'Segoe UI',
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                        maxLines: 3, // Set the maximum number of lines
                        softWrap: true, // Allow text to wrap
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Add space between text and button
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop(); // Close the dialog
                    },
                    child: Text(
                      AppLocalizations.of(context)!.
                      ok,
                      textAlign: TextAlign.end,
                      style: TextStyle(color: booking_green),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
