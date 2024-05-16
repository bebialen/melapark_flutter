import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';

import '../../../blocks/getmybookingdetail/mybookingdetail_bloc.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_event.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_state.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../injection_container.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'customBottom_TicketPageBar.dart';

class TicketPageScreen extends StatefulWidget {
  final String bookingId;
  final bool isCancelled;

  const TicketPageScreen({Key? key, required this.bookingId,required this.isCancelled}) : super(key: key);

  @override
  _TicketPageScreenState createState() => _TicketPageScreenState();
}

class _TicketPageScreenState extends State<TicketPageScreen> {
  late MyBookingDetailBloc _bookingDetailBloc;

  @override
  void initState() {
    super.initState();
    _bookingDetailBloc = sl<MyBookingDetailBloc>()..add(GetMyBookingDetail(widget.bookingId));
  }

  @override
  Widget build(BuildContext context) {
    bool isCancelled = widget.isCancelled;
    print('isCancelled--------------${isCancelled}');
    return BlocProvider<MyBookingDetailBloc>(
      create: (context) => _bookingDetailBloc,
      child: Scaffold(
        backgroundColor: background_lightGrey,
        appBar: CustomAppBar(
          title: 'Booking Details',
          backgroundColor: background_lightGrey,
          arrowColor: booking_white,
          titleColor: booking_white,
        ),
        body: BlocConsumer<MyBookingDetailBloc, MyBookingDetailState>(
          listener: (context, state) {
            if (state is MyBookingDetailDone) {
              // You can add any additional actions here when state is done
            }
          },
          builder: (context, state) {
            if (state is MyBookingDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is MyBookingDetailDone) {
              final bookingDetail = state.getMyBookingDetailApiResponse?.myBookingDetails[0];
              print('bookingDetail -----------:${state.getMyBookingDetailApiResponse?.myBookingDetails[0]}');
              print('bookingDetail startdate-----------:${bookingDetail?.startDate}');
              print('bookingDetail enddate-----------:${bookingDetail?.endDate}');
              return TicketLayoutWidget(
                isCancelled:isCancelled,
                razorpayId: bookingDetail?.payId?.toString() ?? '',
                bookingId: widget.bookingId ?? '',
                paymentID: bookingDetail?.paymentId?.toString() ?? '',
                name: bookingDetail?.fullName ?? '',
                contact: bookingDetail?.contact ?? '',
                vehicle: bookingDetail?.vehicleNo ?? '',
                location: bookingDetail?.locationName ?? '',
                parkinglotName: bookingDetail?.parkingLotName ?? '',
                bookingStatus: bookingDetail?.bookingStatus ?? '',
                amount: bookingDetail?.amount?.toString() ?? '',
                startDate: bookingDetail?.startDate?.toString() ?? '',
                duration: bookingDetail?.duration?.toString() ?? '',
                endDate: bookingDetail?.endDate?.toString() ?? '',
                parkingNumber: bookingDetail?.parkingNumber?.toString() ?? '',
              );
            }
            if (state is MyBookingDetailError) {
              return const Center(child: Icon(Icons.refresh));
            }
            return Container(); // Fallback empty container for other states
          },
        ),
        bottomNavigationBar: Visibility(
            visible: !isCancelled,
            child: CustomBottomTicketPage()),
      ),
    );
  }
}
