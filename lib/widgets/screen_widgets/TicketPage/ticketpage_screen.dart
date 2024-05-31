import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/core/constants/router_constants.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';

import '../../../blocks/getmybookingdetail/mybookingdetail_bloc.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_event.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_state.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../injection_container.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'customBottom_TicketPageBar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';


class TicketPageScreen extends StatefulWidget {
  final String bookingId;
  final bool isCancelled;
  final bool isExtend;
  final bool showDialogText;


  const TicketPageScreen({
    Key? key,
    required this.bookingId,
    required this.isCancelled,
    required this.isExtend,
    required this.showDialogText,
  }) : super(key: key);

  @override
  _TicketPageScreenState createState() => _TicketPageScreenState();
}

class _TicketPageScreenState extends State<TicketPageScreen> {
  late MyBookingDetailBloc _bookingDetailBloc;
  bool showTicket=false;

  @override
  void initState() {
    super.initState();
    _bookingDetailBloc = sl<MyBookingDetailBloc>()
      ..add(GetMyBookingDetail(widget.bookingId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MyBookingDetailBloc>(
      create: (context) => _bookingDetailBloc,
      child: Scaffold(
        backgroundColor: background_lightGrey,
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.bookDet,
          backgroundColor: background_lightGrey,
          arrowColor: Theme.of(context).splashColor,
          titleColor: Theme.of(context).primaryColor,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Theme.of(context).splashColor),
            onPressed: () {
              // context.pushNamed(RouterPath.DailyBookings);
              while (context.canPop()) {
                context.pop();
              }
              context.pushReplacementNamed(RouterPath.home,
                  extra: {"initialScreenIndex": 1});
            },
          ),
        ),
        body: PopScope(
          canPop: false,
          onPopInvoked: (bool didPop) async {
              context.pushReplacementNamed(RouterPath.home, extra: {"initialScreenIndex": 1});
          },
          child: BlocConsumer<MyBookingDetailBloc, MyBookingDetailState>(
            listener: (context, state) {
              if (state is MyBookingDetailDone) {}
            },
            builder: (context, state) {
              if (state is MyBookingDetailLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is MyBookingDetailDone) {
                print(_bookingDetailBloc.state.getMyBookingDetailApiResponse
                        ?.myBookingDetails[0].bookingStatus ==
                    'Reserved');
                return FutureBuilder<Widget>(
                  future: showTicketWidget(context, state),
                  builder: (BuildContext context, AsyncSnapshot<Widget> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return const Center(child: Icon(Icons.error));
                    } else {
                      return snapshot.data!;
                    }
                  },
                );
              }
              if (state is MyBookingDetailError) {
                return const Center(child: Icon(Icons.refresh));
              }
              return Container(); // Fallback empty container for other states
            },
          ),
        ),
        bottomNavigationBar:
            BlocBuilder<MyBookingDetailBloc, MyBookingDetailState>(
          builder: (context, state) {
            if (state is MyBookingDetailDone) {
              final bookingStatus = state.getMyBookingDetailApiResponse
                  ?.myBookingDetails[0].bookingStatus;
              return Visibility(
                visible: bookingStatus == 'Reserved',
                child: CustomBottomTicketPage(),
              );
            }
            return SizedBox
                .shrink(); // Return an empty widget when not applicable
          },
        ),
      ),
    );
  }

  Future<Widget> showTicketWidget(
      BuildContext context, MyBookingDetailState state) async {
    final bookingDetail =
    state.getMyBookingDetailApiResponse!.myBookingDetails.isNotEmpty
        ? state.getMyBookingDetailApiResponse!.myBookingDetails[0]
        : null;

    // Create the TicketLayoutWidget
    Widget ticketLayoutWidget = TicketLayoutWidget(
      isActive: bookingDetail!.isActive ?? 0,
      cancel: bookingDetail.cancel ?? 0,
      cancelFee: bookingDetail.cancelFee ?? 0,
      cancelTime: bookingDetail.cancelTime ?? 0,
      isCancelled: widget.isCancelled,
      isExtend: widget.isExtend ?? false,
      isExtended: bookingDetail.isExtended ?? 0,
      razorpayId: bookingDetail?.payId?.toString() ?? '',
      bookingId: widget.bookingId ?? '',
      paymentID: bookingDetail?.paymentId?.toString() ?? '',
      name: bookingDetail?.fullName ?? '',
      contact: bookingDetail?.contact ?? '',
      vehicle: bookingDetail?.vehicleNo ?? '',
      location: bookingDetail?.locationName ?? '',
      parkinglotName: bookingDetail?.parkingLotName ?? '',
      bookingStatus: bookingDetail?.bookingStatus ?? '',
      amount: bookingDetail?.amount ?? 0,
      startDate: bookingDetail?.startDate?.toString() ?? '',
      duration: bookingDetail?.duration?.toString() ?? '',
      endDate: bookingDetail?.endDate?.toString() ?? '',
      parkingNumber: bookingDetail?.parkingNumber?.toString() ?? '',
      extendedAmount: bookingDetail?.extendAmount ?? 0,
    );

    // Show the parkingSlotdialogBox after TicketLayoutWidget is rendered

    print('widget.showDialogText-----${widget.showDialogText}');
    if (widget.showDialogText == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        parkingSlotdialogBox(context, AppLocalizations.of(context)!.parkingSlot, bookingDetail.parkingLotName.toString(), AppLocalizations.of(context)!.gate,);
        showBottomDialog2(context);
      });
    }

    return ticketLayoutWidget;
  }


  void parkingSlotdialogBox(BuildContext context, String message,parkingSpaceName ,String message2) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Theme.of(context).dialogBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            decoration:
            BoxDecoration(color: Theme.of(context).dialogBackgroundColor),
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
                          message + ' ' + parkingSpaceName+" "+message2,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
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
                      child:  Text(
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
  void showBottomDialog2(BuildContext context) {
    final snackBar = SnackBar(
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.parkingSuccess,
              style: TextStyle(
                color: Theme.of(context).dialogBackgroundColor,
                fontSize: 13,
              ),
              textAlign: TextAlign.start,
            ),
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
            },
            child: Text(
              AppLocalizations.of(context)!.close,
              style: const TextStyle(color: green_light, fontSize: 12),
            ),
          ),
        ],
      ),
      backgroundColor: booking_grey500,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      margin: EdgeInsets.only(left: 10, right: 10),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

}
