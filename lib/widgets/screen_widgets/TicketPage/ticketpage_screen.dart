import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parkochi/core/constants/router_constants.dart';
import 'package:parkochi/widgets/screen_widgets/TicketPage/ticket_layout_widget.dart';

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
  final String allowPopup;

  const TicketPageScreen({
    Key? key,
    required this.bookingId,
    required this.isCancelled,
    required this.isExtend,
    required this.allowPopup,
  }) : super(key: key);

  @override
  _TicketPageScreenState createState() => _TicketPageScreenState();
}

class _TicketPageScreenState extends State<TicketPageScreen> {
  late MyBookingDetailBloc _bookingDetailBloc;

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
          leading: Platform.isIOS
              ? CupertinoNavigationBarBackButton(
                  // iOS-specific back button
                  color: Theme.of(context)
                      .splashColor, // Use the same color as the IconButton on Android
                  onPressed: () {
                    if (shouldAllowPop() == false) {
                      while (context.canPop()) {
                        context.pop(); // Keep popping until the stack is empty
                      }
                      context.pushReplacementNamed(RouterPath.home,
                          extra: {"initialScreenIndex": 1});
                    } else {
                      context.pop(); // Pop once if allowed
                    }
                  },
                )
              : IconButton(
                  // Android or other platforms
                  icon: Icon(
                    Icons.arrow_back,
                    color: Theme.of(context)
                        .splashColor, // Use the same splash color for consistency
                  ),
                  onPressed: () {
                    if (shouldAllowPop() == false) {
                      while (context.canPop()) {
                        context.pop(); // Keep popping until the stack is empty
                      }
                      context.pushReplacementNamed(RouterPath.home,
                          extra: {"initialScreenIndex": 1});
                    } else {
                      context.pop(); // Pop once if allowed
                    }
                  },
                ),
        ),
        body: PopScope(
          canPop: shouldAllowPop(),
          onPopInvoked: (bool didPop) async {
            if (didPop) {
              return;
            }
            while (context.canPop()) {
              context.pop();
            }
            context.pushReplacementNamed(RouterPath.home,
                extra: {"initialScreenIndex": 1});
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
                return FutureBuilder<Widget>(
                  future: showTicketWidget(context, state),
                  builder:
                      (BuildContext context, AsyncSnapshot<Widget> snapshot) {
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

    return TicketLayoutWidget(
      cancellation: bookingDetail!.cancellation ?? '',
      pnumber: bookingDetail!.pnumber ?? '',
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
  }

  bool shouldAllowPop() {
    if (widget.allowPopup == 'true') {
      return true;
    } else
      return false;
  }
}
