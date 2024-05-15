import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/blocks/getmybookingdetail/mybookingdetail_state.dart';
import 'package:winpark/core/constants/Ui_Colors.dart';
import 'package:winpark/widgets/appbar_widgets/appBar_booknowscreen_widget.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_bloc.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_event.dart';
import '../../../injection_container.dart';
import '../../../models/mybooking_detail_model.dart';
import 'customBottom_TicketPageBar.dart';

class TicketPageScreen extends StatefulWidget {
  final String bookingId;

  const TicketPageScreen({super.key, required this.bookingId});

  @override
  _TicketPageScreenState createState() => _TicketPageScreenState();
}

class _TicketPageScreenState extends State<TicketPageScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<MyBookingDetailBloc>(
      create: (context) =>
          sl<MyBookingDetailBloc>()..add(GetMyBookingDetail(widget.bookingId)),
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
              print('bookingDetail startdate-----------:${bookingDetail?.startDate}');
              print('bookingDetail enddate-----------:${bookingDetail?.endDate}');
              return TicketLayoutWidget(
                razorpayId:bookingDetail?.payId?.toString() ?? '',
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
        bottomNavigationBar: CustomBottomTicketPage(),
      ),
    );
  }
}
