import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:winpark/core/constants/text_constants.dart';
import 'package:winpark/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';

import '../../../blocks/getmybookingdetail/mybookingdetail_bloc.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_event.dart';
import '../../../blocks/getmybookingdetail/mybookingdetail_state.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../injection_container.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'customBottom_TicketPageBar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TicketPageScreen extends StatefulWidget {
  final String bookingId;
  final bool isCancelled;
  final bool isExtend;

  const TicketPageScreen({
    Key? key,
    required this.bookingId,
    required this.isCancelled,
    required this.isExtend,
  }) : super(key: key);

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
    return BlocProvider<MyBookingDetailBloc>(
      create: (context) => _bookingDetailBloc,
      child: Scaffold(
        backgroundColor: background_lightGrey,
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.bookDet,
          backgroundColor: background_lightGrey,
          arrowColor: booking_white,
          titleColor: booking_white,
        ),
        body: BlocConsumer<MyBookingDetailBloc, MyBookingDetailState>(
          listener: (context, state) {
            if (state is MyBookingDetailDone) {
            }
          },
          builder: (context, state) {
            if (state is MyBookingDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is MyBookingDetailDone) {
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
        bottomNavigationBar: Visibility(visible: !widget.isCancelled, child: CustomBottomTicketPage()),
      ),
    );
  }

  Future<Widget> showTicketWidget(BuildContext context, MyBookingDetailState state) async {
    final bookingDetail = state.getMyBookingDetailApiResponse!.myBookingDetails.isNotEmpty
        ? state.getMyBookingDetailApiResponse!.myBookingDetails[0]
        : null;

    print('bookingDetail -----------:${bookingDetail}');
    print('bookingDetail startdate-----------:${bookingDetail?.startDate}');
    print('bookingDetail enddate-----------:${bookingDetail?.endDate}');

    // Await here if you have any asynchronous operations

    return TicketLayoutWidget(
      isActive: bookingDetail!.isActive ?? 0,
      cancel:bookingDetail.cancel ?? 0,
      cancelFee:bookingDetail.cancelFee ?? 0,
      cancelTime:bookingDetail.cancelTime ?? 0,
      isCancelled: widget.isCancelled,
      isExtend: widget.isExtend ?? false,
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
      extendedAmount: bookingDetail?.extendAmount?.toString() ?? '',
    );
  }
}

