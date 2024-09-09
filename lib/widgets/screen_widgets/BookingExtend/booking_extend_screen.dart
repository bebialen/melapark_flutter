import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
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
import '../../../blocks/payment/booking_cancel/payment_cancel_bloc.dart';
import '../../../blocks/payment/booking_cancel/payment_cancel_event.dart';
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
  final String cancellation;

  BookingExtendPage(
      {Key? key, required this.bookingId, required this.parkingSpaceName,
        required this.cancellation})
      : super(key: key) {}

  @override
  _BookingExtendPageState createState() => _BookingExtendPageState();
}

class _BookingExtendPageState extends State<BookingExtendPage>
    with SingleTickerProviderStateMixin {
  bool isBookNowClicked = false;
  bool _isChecked = false;
  bool _isButtonDisabled = false;
  int index = 1;
  int selectedIndex = 1;
  bool isExtend = true;
  Vehicle? _selectedVehicle;
  DateTime? _selectedTime;
  DateTime? _selectedDate;
  String? selectedUnitPrice;
  String? _selectedUnitEnd;
  String? _unitType;
  PaymentType? paymentType;
  int? paymentid;
  final Razorpay _razorpay = Razorpay();
  late AnimationController _controller;
  late ScaffoldMessengerState _scaffoldMessengerState;
  late Timer _timer;
  late String cancellation;

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Do something when payment succeeds
    confirmBooking(context, paymentid ?? 0, paymentType,
        response.paymentId ?? "", selectedUnitPrice ?? "");
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    print('paymenterror------------${response.error.toString()}');
    Navigator.of(context).pop();
    cancelBooking();
    // Do something when payment fails
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
  }

  void cancelBooking() {
    //context.read<BookingCancelBloc>().add(PostBookingCancel(widget.bookingId!, paymentid.toString()!, paymentType.toString()));
    bookingCancelDialog(AppLocalizations.of(context)!.bookingCancel);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scaffoldMessengerState = ScaffoldMessenger.of(context);
  }

  void onBooking(BuildContext context) async {
    final amount = selectedUnitPrice ?? '';
    final duration = _selectedUnitEnd;
    final durationType = _unitType;
    print('on booking method');
    print('on booking method:  bookingId: ${widget.bookingId} -----duration -${duration}''${durationType} ----amount: ${amount}  ');

    context.read<BookingExtendStartedBloc>().add(PostBookingExtendStarted(widget.bookingId!, duration!, amount));}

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

    Typedef? typeDef = extendBookDetailsApiResponse?.getTariff?.details
        .typeDefByVehType(primaryVehicle.vehicleType);
    print('typeDef is ${typeDef}');
    if (typeDef != null) {
      setState(() {
        selectedUnitPrice = typeDef.unitForInitialDuration.price;
        _selectedUnitEnd = typeDef.unitForInitialDuration.unitEnd;
        _unitType = extendBookDetailsApiResponse.getTariff?.tariffunit;
        _selectedTime =
            extendBookDetailsApiResponse.dateRange.getEndDateAsDateTime();
        _selectedDate =
            extendBookDetailsApiResponse.dateRange.getEndDateAsDateTime();
        print('_selectedTime in extendbooking------${_selectedTime}');
        print('_selectedDate in extendbooking------${_selectedDate}');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var currentLocale = Localizations.localeOf(context);  //Adjusted fontsize according to the language
    return MultiBlocProvider(
      providers: [
        BlocProvider<ExtendbookDetailsBloc>(
            create: (context) =>
                sl()..add(GetExtendbookDetails(widget.bookingId))),
      ],
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: CustomAppBar(
            title: widget.parkingSpaceName.toString(),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            arrowColor: Theme.of(context).splashColor,
            titleColor: Theme.of(context).secondaryHeaderColor,
            leading: IconButton(
              icon:
                  Icon(Icons.arrow_back, color: Theme.of(context).splashColor),
              onPressed: () {
                // context.pushNamed(RouterPath.DailyBookings);
                context.pop();
              },
            )),
        body: BlocConsumer<ExtendbookDetailsBloc, ExtendBookDetailsState>(
            listener: (_, state) {
          if (state is ExtendBookDetailsDone) {
            if (state.extendBookDetailsApiResponse!.vehicleDetails.isNotEmpty) {
              setInitialState(state.extendBookDetailsApiResponse);
            }
          } else {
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

            _selectedVehicle ??= state
                .extendBookDetailsApiResponse!.vehicleDetails
                .firstWhere((vehicle) => vehicle == 1,
                    orElse: () => state
                        .extendBookDetailsApiResponse!.vehicleDetails.first);

            return SingleChildScrollView(
              child: MultiBlocListener(
                listeners: [
                  BlocListener<BookingExtendStartedBloc,
                      BookingExtendStartedState>(
                    listener: (context, state) async {
                      if (state is BookingExtendStartedError) {
                        bookingExtendStartedDialog(
                            AppLocalizations.of(context)!.conCheck);
                      }
                      if (state is BookingExtendStartedLoading) {
                        Icons.refresh;
                      }
                      if (state is BookingExtendStartedDone) {
                        if (state.bookingExtendStartedApiResponse?.BookingExtendStartedData != null && state.bookingExtendStartedApiResponse?.logCode == 5060) {
                          bookingExtendStartedDialog(AppLocalizations.of(context)!.bookingStarted);
                          int? paymentId = state.bookingExtendStartedApiResponse?.BookingExtendStartedData?.paymentid;
                          paymentid = paymentId;
                          handleStartedPayment(paymentid ?? 0);
                        } else if (state.bookingExtendStartedApiResponse?.logCode == 5062) {
                          setState(() {
                            _isButtonDisabled = false;
                          });
                          bookingdialogBox(context,AppLocalizations.of(context)!.bookingDuplicate);
                        } else if (state.bookingExtendStartedApiResponse?.logCode == 5063) {
                          setState(() {
                            _isButtonDisabled = false;
                          });
                          bookingdialogBox(context,AppLocalizations.of(context)!.parkingFull);
                        }
                      }
                    },
                  ),
                  BlocListener<BookingExtendConfirmBloc,
                      BookingExtendConfirmState>(
                    listener: (context, state) {
                      if (state is BookingExtendConfirmDone) {
                        print("navigate to ticket");
                        context.pushReplacementNamed(RouterPath.ticketPage,
                            queryParameters: {"bookingId": widget.bookingId});
                        WidgetsBinding.instance?.addPostFrameCallback((_) async {
                          showBottomDialog2(context);
                          parkingSlotdialogBox(
                              context,
                              AppLocalizations.of(context)!.parkingExtended);
                        });
                      } else {
                        if (state is BookingConfirmError) {}
                      }
                    },
                  ),
                ],
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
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
                          child:
                              Text(AppLocalizations.of(context)!.bookedVehicle),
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
                                          : Theme.of(context)
                                              .scaffoldBackgroundColor,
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
                                              ? Theme.of(context)
                                                  .scaffoldBackgroundColor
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

                      combineDateTime(_selectedDate, _selectedTime)!
                              .isBefore(DateTime.now().toUtc().toLocal())
                          ? Text(AppLocalizations.of(context)!.bookingDenied)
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
                                  Flexible(
                                    child: RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: AppLocalizations.of(context)!.iAgree,
                                            style: TextStyle(
                                              fontSize: currentLocale.languageCode == 'ta'
                                                  ? 12
                                                  : currentLocale.languageCode == 'ml'
                                                  ? 12
                                                  : currentLocale.languageCode == 'hi'
                                                  ? 12
                                                  : 12.0,
                                              fontWeight: FontWeight.w500,
                                              color: Theme.of(context).primaryColor
                                            ),
                                          ),
                                          TextSpan(
                                            text: AppLocalizations.of(context)!.tnc,
                                            style: TextStyle(
                                              color: booking_green,
                                              fontSize: currentLocale.languageCode == 'ta'
                                                  ? 12
                                                  : currentLocale.languageCode == 'ml'
                                                  ? 12
                                                  : currentLocale.languageCode == 'hi'
                                                  ? 12
                                                  : 12.0,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                context.pushNamed(RouterPath.termsNConditions);
                                              },
                                          ),
                                        ],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.clip,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      Visibility(
                        visible: widget.cancellation != '1',
                        child: Padding(
                          padding: const EdgeInsets.only(left: 23),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline,color: Theme.of(context).primaryColor,size: Checkbox.width,), SizedBox(width: 14,),
                              Text(AppLocalizations.of(context)!.noCancellation,style: TextStyle(
                                // color: Theme.of(context).cardColor,
                                  fontSize: currentLocale.languageCode == 'ta'
                                      ? 12
                                      : currentLocale.languageCode == 'ml'
                                      ? 12
                                      : currentLocale.languageCode == 'hi'
                                      ? 12
                                      : 12.0,
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).primaryColor),
                              ),
                            ],
                          ),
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
              .isBefore(DateTime.now().toUtc().toLocal()),
          child: BottomAppBarWidget(
            selectedUnitPrice: selectedUnitPrice,
            isDisabled: _isButtonDisabled,
            onTap: () async {
              if (!_isButtonDisabled) {
                setState(() {
                  _isButtonDisabled = true;
                });
                if (_isChecked == true) {
                  if (int.parse(selectedUnitPrice ?? "0") == 0) {
                    paymentType = PaymentType.Free;
                    confirmPay(context);
                  } else {
                    Map<String, String> val =
                        await showBottomSheet(context, handleStartedPayment);
                  }
                } else {
                  showBottomDialog(context, AppLocalizations.of(context)!.accTnC);
                }
              }
            },
          ),
        ),
      ),
    );
  }

  void showBottomDialog(BuildContext context,String message) {
    final snackBar = SnackBar(
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              message,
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
              setState(() {
                _isButtonDisabled = false;
              });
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
      margin: EdgeInsets.only(
        left: 10,
        right: 10,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar).closed.then((reason) {
      setState(() {
        _isButtonDisabled = false;
      });
    });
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
              textAlign: TextAlign.center,
            ),
          ),
          TextButton(
            onPressed: () {
              _scaffoldMessengerState.hideCurrentSnackBar();
            },
            child: Text(
              AppLocalizations.of(context)!.close,
              style: TextStyle(color: green_light, fontSize: 12),
            ),
          ),
        ],
      ),
      backgroundColor: booking_grey500,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      margin: EdgeInsets.only(left: 6, right: 6),
    );

    _scaffoldMessengerState.showSnackBar(snackBar);

    // Set a timer to hide the SnackBar after a specified duration
    _timer = Timer(Duration(seconds: 3), () {
      _scaffoldMessengerState.hideCurrentSnackBar();
    });
  }

  void parkingSlotdialogBox(
      BuildContext context, String message) {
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
                          message,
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
                      child: Text(
                        AppLocalizations.of(context)!.ok,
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

  void confirmPay(BuildContext context) {
    onBooking(context);
  }

  Future showBottomSheet(BuildContext context,
      void Function(int paymentid) handleStartedPayment) async{
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext bottomSheetContext) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16)
              ),
              color: Theme.of(context).cardTheme.color
          ),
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
                                Navigator.of(context, rootNavigator: true).pop();
                                paymentType = PaymentType.UPI;
                                confirmPay(context);
                              },
                              child: Text(
                                AppLocalizations.of(context)!.upi,
                                style: TextStyle(
                                  color: booking_green,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          },
                          listener: (BuildContext context, BookingExtendStartedState state) {},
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
                            Navigator.of(context).pop();
                            paymentType = PaymentType.Razorpay;
                            confirmPay(context);
                          },
                          child: Text(
                            AppLocalizations.of(context)!.optPay,
                            style: TextStyle(
                              color: booking_green,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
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
    setState(() {
      _isButtonDisabled=false;
    });
  }

  Widget buildConditionalWidget(int index, ExtendBookDetailsState state) {
    List<UnitData> unitDataList = [];
    String? unitType;
    if (state.extendBookDetailsApiResponse?.getTariff != null) {
      unitType =
          state.extendBookDetailsApiResponse?.getTariff?.details.unitType;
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
              .isAfter(DateTime.now().toUtc().toLocal()) ||
          combineDateTime(_selectedDate, _selectedTime)!.isAtSameMomentAs(
              getNearestFutureMultipleOfFifteen(DateTime.now().toUtc().toLocal())),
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

  void confirmBooking(BuildContext context, int paymentid,
      PaymentType? paymentType, String razorpayid, String amount) {
    String getType() {
      switch (paymentType) {
        case null:
          return "";
        case PaymentType.UPI:
          return AppLocalizations.of(context)!.upi;
        case PaymentType.Razorpay:
          return AppLocalizations.of(context)!.razorpay;
        case PaymentType.Free:
          return AppLocalizations.of(context)!.free;
      }
    }

    print(
        'bookingid-----${widget.bookingId}------razorpayid:--${razorpayid}------paymentid:--${paymentid.toString()}-------duration:------${_selectedUnitEnd}------------paymentype----${getType().toString()}');
    context.read<BookingExtendConfirmBloc>().add(PostBookingExtendConfirm(
        widget.bookingId,
        razorpayid,
        paymentid,
        _selectedUnitEnd!,
        getType().toString()));
  }

  void payThroughRazorPay(
      BuildContext context, int paymentid, PaymentType? paymentType) {
    var options = {
      'key': razorpayapikey,
      'amount': (double.parse(selectedUnitPrice!) * 100).toInt(),
      'name': 'Winpark',
      'description': 'Pay for parking',
      'prefill': {'contact': '8888888888', 'email': 'test@razorpay.com'}
    };
    _razorpay.open(options);
  }

  void bookingdialogBox(BuildContext context, String message) {
    var currentLocale = Localizations.localeOf(context);  //Adjusted fontsize according to the language
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
                          message,
                          textAlign: TextAlign.start,
                          style:  TextStyle(
                              color: booking_grey500,
                              fontFamily: 'Segoe UI',
                              // fontSize: 14,
                              fontSize: currentLocale.languageCode == 'ta'
                                  ? 14
                                  : currentLocale.languageCode == 'ml'
                                  ? 14
                                  : currentLocale.languageCode == 'hi'
                                  ? 14.0
                                  : 14.0,
                              fontWeight: FontWeight.w500),
                          maxLines: 12, // Set the maximum number of lines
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
                        AppLocalizations.of(context)!.ok,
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

  void bookingCancelDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        Future.delayed(Duration(seconds: 1), () {
          Navigator.of(context).pop(); // Close the dialog
        });
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            padding: EdgeInsets.zero,
            decoration:
            BoxDecoration(color: Theme.of(context).dialogBackgroundColor),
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
                            child: const Icon(
                              Icons.refresh, // Icon you want to display
                              color: booking_green, // Color of the icon
                              size: 24, // Size of the icon
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        message,
                        style: TextStyle(color: booking_grey500),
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

  void bookingExtendStartedDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
                0), // Set border radius to 0 for square edges
          ),
          child: Container(
            padding: EdgeInsets.zero,
            decoration:
            BoxDecoration(color: Theme.of(context).dialogBackgroundColor),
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
                            child: const Icon(
                              Icons.refresh, // Icon you want to display
                              color: booking_green, // Color of the icon
                              size: 24, // Size of the icon
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        message,
                        style: TextStyle(color: booking_grey500),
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
}
