
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:winpark/blocks/getBookingExtendDetail/booking_extend_details_event.dart';
import 'package:winpark/blocks/payment/booking_cancel/payment_cancel_event.dart';
import 'package:winpark/blocks/refundRequested/refundRequested_event.dart';
import 'package:winpark/blocks/refundRequested/refundRequested_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_slot_widget.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../../../blocks/getBookingExtendDetail/booking_extend_details_bloc.dart';
import '../../../blocks/payment/booking_cancel/payment_cancel_bloc.dart';
import '../../../blocks/refundRequested/refundRequested_bloc.dart';
import '../../../core/common_utils.dart';
import '../../../core/constants/router_constants.dart';
import '../../../injection_container.dart';
import 'customClipper.dart';
import 'customPainter.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TicketLayoutWidget extends StatefulWidget {
  // Add the TicketData information as properties
  final String paymentID;
  final String name;
  final String contact;
  final String vehicle;
  final String location;
  final String parkinglotName;
  final String bookingStatus;
  final double amount;
  final String bookingId;
  final double extendedAmount;

  final String startDate;
  final String endDate;
  final String duration;
  final String parkingNumber;
  final String razorpayId;
  final bool isCancelled;
  final bool isExtend;
  final int isActive;
  final int cancel;
  final int cancelTime;
  final int cancelFee;
  final int isExtended;



  TicketLayoutWidget({
    required this.paymentID,
    required this.name,
    required this.contact,
    required this.vehicle,
    required this.location,
    required this.parkinglotName,
    required this.bookingStatus,
    required this.amount,
    required this.startDate,
    required this.duration,
    required this.endDate,
    required this.parkingNumber,
    required this.bookingId,
    required this.razorpayId,
    required this.isCancelled,
    required this.isExtend,
    required this.extendedAmount,
    required this.isActive,
    required this.cancel,
    required this.cancelFee,
    required this.cancelTime,
    required this.isExtended,
  });

  @override
  _TicketLayoutWidgetState createState() => _TicketLayoutWidgetState();
}
class _TicketLayoutWidgetState extends State<TicketLayoutWidget> {
  late String paymentID;
  late String name;
  late String contact;
  late String vehicle;
  late String location;
  late String parkinglotName;
  late String bookingStatus;
  late double amount;
  late String bookingId;
  late double extendedAmount;
  late String startDate;
  late String endDate;
  late String duration;
  late String parkingNumber;
  late String razorpayId;
  late bool isCancelled;
  late bool isExtend;
  late int isExtended;
  late int isActive;
  late int cancel;
  late int cancelTime;
  late int cancelFee;
  int cancelFlag = 0;
  bool cancelFlagBool=true;

  @override
  void initState() {
    super.initState();
    _initializeProperties();
    //_calculateCancelFlag();
    _calculateCancelFlagMenu();

  }
  // Future<void> _calculateCancelFlag() async {
  //   await Future.delayed(Duration(milliseconds: 20)); // Simulating async operation
  //   setState(() {
  //     cancelFlag = _performCalculation(); // Replace with your calculation logic
  //   });
  // }

  Future<void> _calculateCancelFlagMenu() async {
    await Future.delayed(Duration(milliseconds: 20)); // Simulating async operation
    setState(() {
      cancelFlagBool = _performTimeCalculation();
      print('cancelflagbool----${cancelFlagBool}');// Replace with your calculation logic
    });
  }

  bool _performTimeCalculation() {
    if(combineDateTime(stringToDateTime(startDate),stringToDateTime(startDate)).isAtSameMomentAs(DateTime.now()) || combineDateTime(stringToDateTime(startDate),stringToDateTime(startDate)).isAfter(getNearestFutureMultipleOfFifteen(DateTime.now()))){
      return true;
    }
    return false;
  }

  // int _performCalculation() {
  //
  //   if(widget.cancel !=0 && widget.cancelTime != 0) {
  //     cancelFlag = 1;
  //   }
  //   return cancelFlag;
  // }

  DateTime stringToDateTime(String dateString) {
    int currentYear = DateTime.now().year;
    dateString = "$dateString, $currentYear";
    DateFormat format = DateFormat("MMMM d, hh:mm a, y");
    DateTime dateTime = format.parse(dateString);
    return dateTime;
  }


  void _initializeProperties() {
    paymentID = widget.paymentID;
    name = widget.name;
    contact = widget.contact;
    vehicle = widget.vehicle;
    location = widget.location;
    parkinglotName = widget.parkinglotName;
    bookingStatus = widget.bookingStatus;
    amount = widget.amount;
    bookingId = widget.bookingId;
    extendedAmount = widget.extendedAmount;
    startDate = widget.startDate;
    endDate = widget.endDate;
    duration = widget.duration;
    parkingNumber = widget.parkingNumber;
    razorpayId = widget.razorpayId;
    isCancelled = widget.isCancelled;
    isExtend = widget.isExtend;
    isExtended=widget.isExtended;
    isActive = widget.isActive;
    cancel = widget.cancel;
    cancelTime = widget.cancelTime;
    cancelFee = widget.cancelFee;
  }
  @override
  void didUpdateWidget(TicketLayoutWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.paymentID != widget.paymentID ||
        oldWidget.name != widget.name ||
        oldWidget.contact != widget.contact ||
        oldWidget.vehicle != widget.vehicle ||
        oldWidget.location != widget.location ||
        oldWidget.parkinglotName != widget.parkinglotName ||
        oldWidget.bookingStatus != widget.bookingStatus ||
        oldWidget.amount != widget.amount ||
        oldWidget.bookingId != widget.bookingId ||
        oldWidget.extendedAmount != widget.extendedAmount ||
        oldWidget.startDate != widget.startDate ||
        oldWidget.endDate != widget.endDate ||
        oldWidget.duration != widget.duration ||
        oldWidget.parkingNumber != widget.parkingNumber ||
        oldWidget.razorpayId != widget.razorpayId ||
        oldWidget.isCancelled != widget.isCancelled ||
        oldWidget.isExtend != widget.isExtend ||
        oldWidget.isActive != widget.isActive ||
        oldWidget.cancel != widget.cancel ||
        oldWidget.cancelTime != widget.cancelTime ||
        oldWidget.cancelFee != widget.cancelFee ||
        oldWidget.isExtended != widget.isExtended) {
      _initializeProperties();
      setState(() {
              });
    }
  }
  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(10),
                child: Center(
                  child: ClipPath(
                    clipper: DolDurmaClipper(holeRadius: 30, bottom: 165),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(1),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(10),
                                topLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                                bottomLeft: Radius.circular(10)),
                            color: Theme.of(context).cardTheme.color,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Column(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Text(AppLocalizations.of(context)!.pay,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14,
                                                    color: Theme.of(context).secondaryHeaderColor)),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            Column(
                                              children: [
                                                Text('${widget.paymentID}',
                                                    style: TextStyle(
                                                        color: Theme.of(context).primaryColor,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 18)),
                                              ],
                                            ),
                                          ],
                                        ),
                                        MultiBlocProvider(
                                          providers: [
                                            BlocProvider<BookingCancelBloc>(
                                              create: (context) => sl<BookingCancelBloc>(),
                                            ),
                                            BlocProvider<RefundRequestedBloc>(
                                              create: (context) => sl<RefundRequestedBloc>(),
                                            ),
                                          ],

                                          child: Column(
                                            children: [
                                              Visibility(
                                                visible: widget.isActive==1, // Show GestureDetector only if isCancelled is true
                                                child: GestureDetector(
                                                  onTap: () {
                                                    // Define the behavior for the tap event
                                                    print('Image tapped');
                                                  },
                                                  child: PopupMenuButton<String>(
                                                    color:Theme.of(context).scaffoldBackgroundColor,
                                                    icon: Container(
                                                      alignment: Alignment.center,
                                                      decoration: BoxDecoration(
                                                        color: Theme.of(context).cardTheme.color,
                                                      ),
                                                      child: Image.asset(
                                                        'assets/images/kebab.png',
                                                        color: booking_green,
                                                        height: 30.0,
                                                        width: 30.0,
                                                      ),
                                                    ),
                                                    onSelected: (String value) {
                                                      // Handle the selected value here
                                                      if (value == AppLocalizations.of(context)!.cancel) {
                                                        // Trigger the booking cancel dialog
                                                          bookingCancelDialog(context);
                                                      }
                                                      if(value ==AppLocalizations.of(context)!.
                                                      extend){
                                                        navigateToBookingExtend(widget.bookingId,true);
                                                      }
                                                      // Handle other actions if needed
                                                    },
                                                    itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                                                      PopupMenuItem<String>(
                                                        value: AppLocalizations.of(context)!.
                                                        share,
                                                        child: Text(AppLocalizations.of(context)!.
                                                        share),
                                                      ),
                                                      PopupMenuItem<String>(
                                                        value: AppLocalizations.of(context)!.
                                                        support,
                                                        child: Text(AppLocalizations.of(context)!.
                                                        support),
                                                      ),
                                                      if(cancelFlagBool == true)
                                                        PopupMenuItem<String>(
                                                          value: AppLocalizations.of(context)!.
                                                          cancel,
                                                          child: Text(AppLocalizations.of(context)!.
                                                          cancel),
                                                        ),

                                                      PopupMenuItem<String>(
                                                        value: AppLocalizations.of(context)!.
                                                        extend,
                                                        child: Text(AppLocalizations.of(context)!.
                                                        extend),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(widget.parkinglotName,
                                            softWrap: true,
                                            maxLines: 3,
                                            style: TextStyle(
                                              color: Theme.of(context).primaryColor,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14,
                                            ))
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(widget.location,
                                            style: TextStyle(
                                                fontWeight: FontWeight.w400,
                                                color: Theme.of(context).secondaryHeaderColor,
                                                fontSize: 14)),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 0.5,
                                      width: MediaQuery.of(context).size.width -
                                          60,
                                      color:Theme.of(context).primaryColor,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  12.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                          name,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color: Theme.of(context).secondaryHeaderColor)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  12.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                          contact,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color: Theme.of(context).secondaryHeaderColor)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  12.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                          vehField,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color: Theme.of(context).secondaryHeaderColor)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  0.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                             bookStat,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color: Theme.of(context).secondaryHeaderColor)),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 10.0,
                                              left: 10.0,
                                              right: 0.0,
                                              top:
                                                  0.0), // Bottom and left padding
                                          child: Text(widget.name,
                                              style: TextStyle(
                                                  color:Theme.of(context).primaryColor,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 10.0,
                                              left: 10.0,
                                              right: 0.0,
                                              top:
                                                  0.0), // Bottom and left padding
                                          child: Text(widget.contact,
                                              style: TextStyle(
                                                  color: Theme.of(context).primaryColor,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 10.0,
                                              left: 10.0,
                                              right: 0.0,
                                              top:
                                                  0.0), // Bottom and left padding
                                          child: Text(widget.vehicle,
                                              style: TextStyle(
                                                  color: Theme.of(context).primaryColor,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 0.0,
                                              left: 10.0,
                                              right: 0.0,
                                              top:
                                                  0.0), // Bottom and left padding
                                          child: Text(widget.bookingStatus,
                                              style: TextStyle(
                                                  color: Theme.of(context).primaryColor,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16)),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 0.5,
                                      width: MediaQuery.of(context).size.width -
                                          60,
                                      color: Theme.of(context).secondaryHeaderColor,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                TicketSlotWidget(
                                  isExtend:widget.isExtend,
                                  startDate: widget.startDate,
                                  duration:widget.duration,
                                  endDate: widget.endDate,
                                  parkinglotName: widget.parkinglotName,
                                  parkingNumber: widget.parkingNumber,
                                ),
                                SizedBox(height: 15),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      child: Text(
                                          AppLocalizations.of(context)!.
                                          parkassign,
                                          textAlign: TextAlign.start,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                              color: Theme.of(context).secondaryHeaderColor)),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 17),
                                CustomPaint(
                                  size: Size(
                                      MediaQuery.of(context).size.width - 40,
                                      1),
                                  painter: DashedLinePainter(
                                      dashWidth: 7.5, dashSpace: 12),
                                ),
                                SizedBox(height: 15),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(AppLocalizations.of(context)!.
                                    amtDet,
                                        style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16)),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  8.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                          serCharge,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color: Theme.of(context).secondaryHeaderColor)),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 8.0,
                                              left: 10.0,
                                              right: 0.0,
                                              top:
                                                  0.0), // Bottom and left padding
                                          child: Row(
                                            children: [
                                              Icon(
                                                  Icons.currency_rupee_outlined,
                                                  size: Checkbox.width),
                                              //--------------------------------since value added service is not added in api,i will use '0.0' as its value--------------------
                                              Text('0.0',
                                                  style: TextStyle(
                                                      color: Theme.of(context).primaryColor,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 18)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 0.5,
                                      width: MediaQuery.of(context).size.width -
                                          60,
                                      color: Theme.of(context).secondaryHeaderColor,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                Visibility(
                                  visible: widget.isExtended == 1,
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                top: 8.0,
                                                bottom:
                                                4.0), // Bottom padding of 8.0
                                            child: Text(AppLocalizations.of(context)!.
                                            extendCharge,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14,
                                                    color: Theme.of(context).primaryColor)),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 8.0,
                                                left: 10.0,
                                                right: 0.0,
                                                top:
                                                0.0), // Bottom and left padding
                                            child: Row(
                                              children: [
                                                Icon(
                                                    Icons.currency_rupee_outlined,
                                                    size: Checkbox.width),
                                                Text((widget.extendedAmount.toString().isNotEmpty ? widget.extendedAmount.toString() : "0.0"),
                                                    style: TextStyle(
                                                        color: Theme.of(context).primaryColor,
                                                        fontWeight: FontWeight.w500,
                                                        fontSize: 18)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 8.0,
                                              bottom:
                                                  4.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                          total,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14,
                                                  color: Theme.of(context).primaryColor)),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom:
                                                  8.0), // Bottom padding of 8.0
                                          child: Text(AppLocalizations.of(context)!.
                                          incGst,
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  color: Theme.of(context).primaryColor)),
                                        )
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 8.0,
                                              left: 10.0,
                                              right: 0.0,
                                              top:
                                                  0.0), // Bottom and left padding
                                          child: Row(
                                            children: [
                                              Icon(
                                                  Icons.currency_rupee_outlined,
                                                  size: Checkbox.width),
                                              Visibility(
                                                visible: widget.isExtended == 1,
                                                child: Text(
                                                    (widget.amount+widget.extendedAmount).toString(),
                                                    style: TextStyle(
                                                        color: Theme.of(context).primaryColor,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 18)),
                                              ),
                                              Visibility(
                                                visible: widget.isExtended !=1,
                                                child: Text(widget.amount.toString(),
                                                    style: TextStyle(
                                                        color: Theme.of(context).cardColor,
                                                        fontWeight:
                                                        FontWeight.w500,
                                                        fontSize: 18)),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }


  void cancelBooking() {
    context.read<BookingCancelBloc>().add(PostBookingCancel(
        widget.bookingId, widget.paymentID, widget.razorpayId));
    refundRequested(context);
  }

  void refundRequested(BuildContext context) {
    String charges = '0';
    DateTime now = DateTime.now();
    String cancelTime = DateFormat('dd-MM-yyyy h:mm a').format(now);
    print(cancelTime);
   context.read<RefundRequestedBloc>().add(PostRefundRequested(
        widget.bookingId,
        widget.razorpayId,
        widget.amount.toString(),
        charges,
        cancelTime));
    bookingCancelSuccessDialog(context);

  }

  void navigateToTicketPage(String bookingid, bool isCancelled) {
    //GoRouter.of(context).go('/ticketpage');
    print('im in navigateToTicketPage------------------');
     context.pushNamed(RouterPath.ticketPage,queryParameters: {"bookingId": widget.bookingId,"isCancelled":isCancelled.toString()});
  }

  void navigateToBookingExtend(String bookingid, bool isExtend) {
   // GoRouter.of(context).go('/booking-ExtendPage');
    print('im in navigateToBookingExtend------------------');
    context.pushNamed(RouterPath.bookingExtendPage,queryParameters: {"bookingId": widget.bookingId,"parkingSpaceName":widget.parkinglotName});
  }

  void bookingCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${AppLocalizations.of(context)!.confirmam} ${widget.amount}${AppLocalizations.of(context)!.confirmEnd}',
                    style: TextStyle(color: booking_grey500, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child:  Text(
                        AppLocalizations.of(context)!.
                        no,
                        style: TextStyle(color: green_light, fontSize: 12),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        cancelBooking();
                      },
                      child:  Text(
                        AppLocalizations.of(context)!.
                        yes,
                        style: TextStyle(color: green_light, fontSize: 12),
                      ),
                    ),
                  ],),// Add some space between the text and the buttons


                ],
              ),
            ),

          ),

        );
      },
    );
  }

  void bookingCancelSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {

        return BlocListener<RefundRequestedBloc, RefundRequestedState>(
          listener: (context, state) {
            if (state is RefundRequestedLoading) {
              print('Refund requested loading...');
            } else if (state is RefundRequestedError) {
              print('Error occurred during refund request: ${state.error.toString()}');
            } else if (state is RefundRequestedDone) {
              print('Refund request successful!');
            }
          },
          child: Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.bookCancel,
                      style: TextStyle(color: booking_grey500, fontSize: 13),
                      textAlign: TextAlign.start,
                    ),
                    TextButton(
                      onPressed: () {
                          Navigator.of(context).pop();
                          bool isCancelled = true;
                          navigateToTicketPage(widget.bookingId,isCancelled ); // Navigate to ticket page

                      },
                      child:  Text(
                        AppLocalizations.of(context)!.
                        ok,
                        style: TextStyle(
                          color: green_light,
                          fontSize: 12,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

