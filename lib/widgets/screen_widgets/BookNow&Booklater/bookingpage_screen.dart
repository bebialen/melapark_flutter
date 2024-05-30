import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_bloc.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_event.dart';
import 'package:winpark/blocks/payment/booking_confirm/payment_confirm_state.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_bloc.dart';
import 'package:winpark/blocks/payment/booking_started/payment_started_event.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_bloc.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_state.dart';
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/core/constants/notificationconstants.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/pre_book_details.dart';
import 'package:winpark/widgets/shared_pref_helper.dart';
import '../../../blocks/getcompanydetails/remote_getcompanydetails_event.dart';
import '../../../blocks/getorgdetails/remote_getorgdetails_event.dart';
import '../../../blocks/payment/booking_started/payment_started_state.dart';
import '../../../blocks/prebook_detials/prebook_details_event.dart';
import '../../../core/common_utils.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/router_constants.dart';
import '../../../core/constants/text_constants.dart';
import '../../../features/widgets/booknow_widgets/togglebuttonbooking.dart';
import 'package:intl/intl.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'booknow_timeduration_widget.dart';
import 'bottomAppBar_widget.dart';
import 'package:winpark/injection_container.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

enum PaymentType {
  UPI,
  Razorpay,
  Free,
}

class BookingPage extends StatefulWidget {
  final String parkingSpaceId;
  final String parkingSpaceName;
  final List<String> vehicleType;

  BookingPage(
      {Key? key,
      required this.parkingSpaceId,
      required this.parkingSpaceName,
      required this.vehicleType})
      : super(key: key) {}

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage>
    with SingleTickerProviderStateMixin {
  bool isBookNowClicked = true;
  bool _isChecked = false;
  int index = 0;
  int selectedIndex = 0;
  Vehicle? _selectedVehicle;
  DateTime? _selectedTime = getNearestFutureMultipleOfFifteen(DateTime.now());
  DateTime? _selectedDate = DateTime.now();
  String? selectedUnitPrice;
  String? _selectedUnitEnd;
  String? _unitType;
  PaymentType? paymentType;
  int? paymentid;
  String? bookingid;
  final Razorpay _razorpay = Razorpay();
  late AnimationController _controller;
  bool isExtend = false;
  List<String> satisfiedVehicleTypes = [];
  List<String> vehicleType = [];

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Do something when payment succeeds
    confirmBooking(context, paymentid ?? 0, paymentType, bookingid ?? "",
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
    final durations = _selectedUnitEnd;
    final durationType = _unitType;

    print(
        'bookdate: ${bookdate}---booktime:${booktime}-----duration: ${duration}-----durationtype: ${durationType}');
    context.read<BookingStartedBloc>().add(PostBookingStarted(
        widget.parkingSpaceId,
        vehid.toString(),
        bookdate,
        booktime,
        durations! + durationType!,
        amount));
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

  setInitialState(PreBookDetailsApiResponse? preBookDetailsApiResponse,
      List<String> selectedVehicleTypes) {
    Vehicle? primaryVehicle = preBookDetailsApiResponse?.vehicleDetails
        .firstWhereOrNull((element) => element.isPrimary == 1);
    String defaultVehicleType = primaryVehicle?.vehicleType ?? 'Car';
    String? vehicleTypeToUse = selectedVehicleTypes.contains(defaultVehicleType)
        ? defaultVehicleType
        : 'Car';
    Typedef? typeDef = preBookDetailsApiResponse?.getTariff?.details
        .typeDefByVehType(vehicleTypeToUse);
    if (typeDef != null) {
      setState(() {
        selectedUnitPrice = typeDef.unitForInitialDuration.price;
        _selectedUnitEnd = typeDef.unitForInitialDuration.unitEnd;
        _unitType = preBookDetailsApiResponse?.getTariff?.tariffunit;
      });
    }
  }

  void AfterBookingStarted(
      BuildContext context, String? paymentid, String? bookingid) async {}

  @override
  Widget build(BuildContext context) {
    PrebookDetailsBloc prebookDetailBloc =
        BlocProvider.of<PrebookDetailsBloc>(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider<PrebookDetailsBloc>(
            create: (context) => sl()
              ..add(GetPrebookDetails(parkingSpaceId: widget.parkingSpaceId))),
      ],
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: CustomAppBar(
          title: widget.parkingSpaceName.toString(),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          arrowColor: Theme.of(context).splashColor,
          titleColor: Theme.of(context).secondaryHeaderColor,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Theme.of(context).splashColor),
            onPressed: () {
              // context.pushNamed(RouterPath.DailyBookings);
              context.pop();
            },
          ),
        ),
        body: BlocConsumer<PrebookDetailsBloc, PrebookDetailsState>(
            listener: (_, state) {
          if (state is PrebookDetailsDone) {
            final List<Vehicle>? vehicleDetails =
                state.preBookDetailsApiResponse?.vehicleDetails;
            if (vehicleDetails != null) {
              List<String> vehicleTypeList = widget.vehicleType
                  .map((type) => type.replaceAll(RegExp(r'[",]'), '').trim())
                  .toList();
              for (var vehicleDetail in vehicleDetails) {
                String? vehicleType = vehicleDetail.vehicleType;
                if (vehicleTypeList.contains(vehicleType)) {
                  satisfiedVehicleTypes
                      .add(vehicleType); // Add to list of satisfied types
                }
              }
              if (satisfiedVehicleTypes.isEmpty) {
                context.pushNamed(RouterPath.editVehicle);
                WidgetsBinding.instance?.addPostFrameCallback((_) {
                  bookingdialogBox(context, noVehicle);
                });
              } else {
                setInitialState(
                    state.preBookDetailsApiResponse, satisfiedVehicleTypes);
              }
            }
          }
        }, builder: (_, state) {
          if (state is PrebookDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is PrebookDetailsError) {
            return const Center(child: Icon(Icons.refresh));
          }
          if (state is PrebookDetailsDone) {
            if (state.preBookDetailsApiResponse!.vehicleDetails.isNotEmpty) {
              _selectedVehicle ??=
                  state.preBookDetailsApiResponse!.vehicleDetails.firstWhere(
                (vehicle) =>
                    vehicle.isPrimary == 1 &&
                    satisfiedVehicleTypes.contains(vehicle.vehicleType),
                orElse: () =>
                    state.preBookDetailsApiResponse!.vehicleDetails.first,
              );

              return SingleChildScrollView(
                child: MultiBlocListener(
                  listeners: [
                    BlocListener<BookingStartedBloc, BookingStartedState>(
                      listener: (context, state) async {
                        if (state is BookingStartedError) {
                          print(
                              'in BookingStartedError --------------${state.bookingStartedApiResponse?.bookingStartedData}');
                        }
                        if (state is BookingStartedLoading) {
                          Icons.refresh;
                        }
                        if (state is BookingStartedDone) {
                          if (state.bookingStartedApiResponse
                                  ?.bookingStartedData !=
                              null) {
                            bookingDialog(
                                AppLocalizations.of(context)!.bookingStarted);
                            await Future.delayed(
                                const Duration(milliseconds: 200));
                            Navigator.pop(context);
                            int? paymentId = state.bookingStartedApiResponse
                                ?.bookingStartedData?.paymentid;
                            String? bookingId = state.bookingStartedApiResponse
                                ?.bookingStartedData?.bookingid;
                            paymentid = paymentId;
                            bookingid = bookingId;
                            handleStartedPayment(paymentid ?? 0, bookingid);
                          } else {
                            bookingdialogBox(
                                context,
                                AppLocalizations.of(context)!
                                    .bookingAlreadyExist);
                          }
                        }
                      },
                    ),
                    BlocListener<BookingConfirmBloc, BookingConfirmState>(
                      listener: (context, state) {
                        if (state is BookingConfirmDone) {
                          print("navigate to ticket");
                          context.pushNamed(RouterPath.ticketPage,
                              queryParameters: {"bookingId": bookingid});
                          WidgetsBinding.instance
                              ?.addPostFrameCallback((_) async {
                            showBottomDialog2(context);
                            await Future.delayed(const Duration(seconds: 1));
                            Navigator.pop(context);
                            parkingSlotdialogBox(context, parkingSlot, gate);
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
                        Center(
                          child: ToggleButtonsSample(
                            onIndexChanged: (index) {
                              setState(() {
                                selectedIndex = index;
                                _selectedTime =
                                    getNearestFutureMultipleOfFifteen(
                                        DateTime.now());
                              });
                              print('selectedTime--------${_selectedTime}');
                            },
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                                AppLocalizations.of(context)!.selectVehicle),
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
                                  .preBookDetailsApiResponse!.vehicleDetails
                                  .map((vehicleDetail) {
                                bool isSelected =
                                    _selectedVehicle?.id == vehicleDetail.id;
                                bool isSatisfiedType = satisfiedVehicleTypes
                                    .contains(vehicleDetail.vehicleType);
                                return InkWell(
                                  onTap: () {
                                    print(
                                        "satisfiedVehicleTypes.contains(vehicleDetail.vehicleType) ${satisfiedVehicleTypes}");
                                    setState(() {
                                      if (isSatisfiedType) {
                                        _selectedVehicle = vehicleDetail;

                                        Vehicle? primaryVehicle = vehicleDetail;
                                        String defaultVehicleType =
                                            primaryVehicle?.vehicleType ??
                                                'Car';
                                        String? vehicleTypeToUse =
                                            satisfiedVehicleTypes.contains(
                                                    defaultVehicleType)
                                                ? defaultVehicleType
                                                : 'Car';
                                        Tariff? tariff = state
                                            .preBookDetailsApiResponse!
                                            ?.getTariff;
                                        TariffDetail? detail = tariff?.details;
                                        Typedef? typeDef =

                                            detail?.typeDefByVehType(vehicleTypeToUse);
                                        if (typeDef != null) {
                                          print('selectedUnitPrice-------------/*/****${selectedUnitPrice}');
                                          setState(() {
                                            selectedUnitPrice = typeDef
                                                .unitForInitialDuration.price;
                                            _selectedUnitEnd = typeDef
                                                .unitForInitialDuration.unitEnd;
                                            _unitType = prebookDetailBloc
                                                .state
                                                .preBookDetailsApiResponse
                                                ?.getTariff
                                                ?.tariffunit;
                                          });
                                        }
                                      } else {
                                        bookingdialogBox(
                                            context, vehicleNotApplicable);
                                      }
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
                                getNearestFutureMultipleOfFifteen(
                                    DateTime.now()))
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
                                    Text(
                                      AppLocalizations.of(context)!.iAgree,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        context.pushNamed(
                                            RouterPath.termsNConditions);
                                      },
                                      child: Text(
                                        AppLocalizations.of(context)!.tnc,
                                        style: const TextStyle(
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
          }

          return const SizedBox();
        }),
        bottomNavigationBar: Visibility(
          visible: !combineDateTime(_selectedDate, _selectedTime)!
              .isBefore(getNearestFutureMultipleOfFifteen(DateTime.now())),
          child: BottomAppBarWidget(
            selectedUnitPrice: selectedUnitPrice,
            onTap: () async {
              print('BottomAppBarWidget---------${selectedUnitPrice}');
              if (_isChecked == true) {
                if (int.parse(selectedUnitPrice ?? "0") == 0) {
                  print('selectedUnitPrice---------${selectedUnitPrice}');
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
          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5),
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
                      AppLocalizations.of(context)!.accTnC,
                      style:
                           TextStyle(color: Theme.of(context).dialogBackgroundColor, fontSize: 13),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      AppLocalizations.of(context)!.close,
                      style: const TextStyle(color: green_light, fontSize: 12),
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

  void showBottomDialog2(BuildContext context) {
    showModalBottomSheet(
      context: context,
      barrierColor:
          Colors.transparent, // Use a transparent background for the sheet
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.only(left: 5, right: 5, bottom: 5),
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
                      parkingSuccess,
                      style: TextStyle(
                          color: Theme.of(context).dialogBackgroundColor,
                          fontSize: 13),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      AppLocalizations.of(context)!.close,
                      style: const TextStyle(color: green_light, fontSize: 12),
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
      void Function(int paymentid, String? bookingid) handleStartedPayment) {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext bottomSheetContext) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              color: Theme.of(context).cardTheme.color),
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
                        BlocConsumer<BookingStartedBloc, BookingStartedState>(
                          builder: (context, state) {
                            return TextButton(
                              onPressed: () {
                                // onBooking(context);
                                Navigator.of(context, rootNavigator: true)
                                    .pop();
                                paymentType = PaymentType.UPI;
                                confirmPay(context);
                              },
                              child: Text(
                                AppLocalizations.of(context)!.upi,
                                style: const TextStyle(
                                  color: booking_green,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            );
                          },
                          listener: (BuildContext context,
                              BookingStartedState state) {},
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
                            style: const TextStyle(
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


  Widget buildConditionalWidget(int index, PrebookDetailsState state) {
    List<UnitData> unitDataList = [];
    String? unitType;
    if (state.preBookDetailsApiResponse?.getTariff != null) {
      unitType = state.preBookDetailsApiResponse?.getTariff?.details.unitType;
    }
    String? selectedVehicleType = _selectedVehicle?.vehicleType;
    print('selectedVehicleTYpe=-=-=-=-=-=${selectedVehicleType}');
    Tariff? tariff = state.preBookDetailsApiResponse?.getTariff;

    if (tariff != null) {
      for (Typedef typeDef in tariff!.details.typeDefs) {
        if (typeDef.vehType == selectedVehicleType) {
          for (Unit unit in typeDef.unitValues.units) {
            if (unit.chargingMethod == 'Fixed') {
              String price = unit.price;
              String unitEnd = unit.unitEnd;
              print('unitend-=-=-=-${unitEnd}-------price:${price}');
              unitDataList.add(UnitData(
                  unitEnd: unitEnd,
                  unitPrice: price,
                  unitType: unitType ?? '',
              ));


              // Vehicle? primaryVehicle = preBookDetailsApiResponse?.vehicleDetails
              //     .firstWhereOrNull((element) => element.isPrimary == 1);
              // String defaultVehicleType = primaryVehicle?.vehicleType ?? 'Car';
              // String? vehicleTypeToUse = selectedVehicleTypes.contains(defaultVehicleType)
              //     ? defaultVehicleType
              //     : 'Car';
              // Typedef? typeDef = preBookDetailsApiResponse?.getTariff?.details
              //     .typeDefByVehType(vehicleTypeToUse);
              // if (typeDef != null) {
              //   setState(() {
              //     selectedUnitPrice = typeDef.unitForInitialDuration.price;
              //     _selectedUnitEnd = typeDef.unitForInitialDuration.unitEnd;
              //     _unitType = preBookDetailsApiResponse?.getTariff?.tariffunit;
              //   });
              // }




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
      isExtend: false,
    );
  }

  void handleStartedPayment(int paymentid, String? bookingid) {
    switch (paymentType) {
      case null:
      // TODO: Handle this case.
      case PaymentType.UPI:
      // TODO: Handle this case.
      case PaymentType.Razorpay:
        print("payment thgrough razorpay");
        payThroughRazorPay(context, paymentid, paymentType, bookingid);
      case PaymentType.Free:
        confirmBooking(
            context, paymentid, paymentType, bookingid ?? "", "Free", "0");
    }
  }

  void confirmBooking(
      BuildContext context,
      int paymentid,
      PaymentType? paymentType,
      String bookingid,
      String razorpayid,
      String amount) {
    String getType() {
      switch (paymentType) {
        case null:
          return "";
        case PaymentType.UPI:
          return "UPI";
        case PaymentType.Razorpay:
          return "Razorpay";
        case PaymentType.Free:
          return "Free";
      }
    }

    context.read<BookingConfirmBloc>().add(PostBookingConfirm(
        bookingid, paymentid, razorpayid, double.parse(amount), getType()));
  }

  void payThroughRazorPay(BuildContext context, int paymentid,
      PaymentType? paymentType, String? bookingid) {
    var options = {
      'key': razorpayapikey,
      'amount': (double.parse(selectedUnitPrice!) * 100).toInt(),
      'name': 'Winpark',
      'description': 'Pay for parking',
      'prefill': {'contact': '8888888888', 'email': 'test@razorpay.com'}
    };
    _razorpay.open(options);
  }

  void bookingDialog(String message) {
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

  void bookingdialogBox(BuildContext context, String message) {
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
                      child: const Text(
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

  void parkingSlotdialogBox(
      BuildContext context, String message, String message2) {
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
                          message + ' ' + widget.parkingSpaceName + message2,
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
                      child: const Text(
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
}

class UnitData {
  final String unitEnd;
  final String unitPrice;
  final String unitType;

  UnitData(
      {required this.unitEnd, required this.unitPrice, required this.unitType});
}
