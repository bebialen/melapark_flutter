import 'dart:async';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:parkochi/blocks/getprofiledetails/remote_getprofiledetails_event.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_bloc.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_event.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_state.dart';
import 'package:parkochi/blocks/payment/booking_started/payment_started_bloc.dart';
import 'package:parkochi/blocks/payment/booking_started/payment_started_event.dart';
import 'package:parkochi/blocks/prebook_detials/prebook_details_bloc.dart';
import 'package:parkochi/blocks/prebook_detials/prebook_details_state.dart';
import 'package:parkochi/core/constants/constants.dart';
import 'package:parkochi/models/pre_book_details.dart';
import '../../../blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import '../../../blocks/getprofiledetails/remote_getprofiledetails_state.dart';
import '../../../blocks/payment/booking_started/payment_started_state.dart';
import '../../../blocks/prebook_detials/prebook_details_event.dart';
import '../../../core/common_utils.dart';
import '../../../core/constants/Ui_Colors.dart';
import '../../../core/constants/router_constants.dart';
import '../../../features/widgets/booknow_widgets/togglebuttonbooking.dart';
import 'package:intl/intl.dart';
import '../../appbar_widgets/appBar_booknowscreen_widget.dart';
import 'booknow_timeduration_widget.dart';
import 'bottomAppBar_widget.dart';
import 'package:parkochi/injection_container.dart';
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
  final String cancellation;

  BookingPage(
      {Key? key,
        required this.parkingSpaceId,
        required this.parkingSpaceName,
        required this.vehicleType,
        required this.cancellation})
      : super(key: key) {}

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage>
    with SingleTickerProviderStateMixin {
  bool isBookNowClicked = true;
  bool _isChecked = false;
  bool _isButtonDisabled = false;
  int index = 0;
  int selectedIndex = 0;
  Vehicle? _selectedVehicle;
  DateTime? _selectedTime = getNearestFutureMultipleOfFifteen(DateTime.now().toUtc().toLocal());
  DateTime? _selectedDate = DateTime.now().toUtc().toLocal();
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
  late ScaffoldMessengerState _scaffoldMessengerState;
  late Timer _timer;
  late String cancellation;
  String? phoneNo;
  String? emailId;

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    // Do something when payment succeeds
    confirmBooking(context, paymentid ?? 0, paymentType, bookingid ?? "",
        response.paymentId ?? "", selectedUnitPrice ?? "");
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Navigator.of(context).pop();
    cancelBooking();
    // Do something when payment fails
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    // Do something when an external wallet was selected
  }

  void cancelBooking() {
    //context.read<BookingCancelBloc>().add(PostBookingCancel(bookingid!, paymentid.toString()!, paymentType.toString()));
    bookingCancelDialog(AppLocalizations.of(context)!.bookingCancel);
  }


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scaffoldMessengerState = ScaffoldMessenger.of(context);
  }

  void onBooking(BuildContext context) async {
    final amount = selectedUnitPrice ?? '';
    final vehid = _selectedVehicle?.id ?? '';
    final bookdate = DateFormat('dd-MM-yyyy').format(_selectedDate!);
    final booktime = DateFormat('h:mm a').format(_selectedTime!);
    final durations = _selectedUnitEnd;
    final durationType = _unitType;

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
    PrebookDetailsBloc prebookDetailBloc = BlocProvider.of<PrebookDetailsBloc>(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider<RemoteGetProfileDetailsBloc>(create: (context) => sl()..add(const getProfileDetails())),
        BlocProvider<PrebookDetailsBloc>(create: (context) => sl()..add(GetPrebookDetails(parkingSpaceId: widget.parkingSpaceId))),
      ],
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: CustomAppBar(
          title: widget.parkingSpaceName.toString(),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          arrowColor: Theme.of(context).splashColor,
          titleColor: Theme.of(context).secondaryHeaderColor,
          leading: Platform.isIOS
              ? CupertinoNavigationBarBackButton(  // iOS-specific back button
            color: Theme.of(context).splashColor,  // Consistent color for both platforms
            onPressed: () {
              context.pop();  // Pop the current route on iOS
            },
          )
              : IconButton(  // Android or other platforms
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).splashColor,  // Consistent color for both platforms
            ),
            onPressed: () {
              context.pop();  // Pop the current route on Android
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
                    context.pushReplacementNamed(RouterPath.editVehicle);
                    WidgetsBinding.instance?.addPostFrameCallback((_) {
                      bookingdialogBox(
                          context, AppLocalizations.of(context)!.noVehicle);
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
              var currentLocale = Localizations.localeOf(context);  //Adjusted fontsize according to the language

              return SingleChildScrollView(
                child: MultiBlocListener(
                  listeners: [

                    BlocListener<RemoteGetProfileDetailsBloc,RemoteGetProfileDetailsState>(
                      listener: (context,state) async{
                        if(state is RemoteGetProfileDetailsLoading){
                          Icons.refresh;
                        }
                        if(state is RemoteGetProfileDetailsDone){

                          setState(() {
                            phoneNo = state.getProfileDetails?.userProfiles[0].phone;
                            emailId = state.getProfileDetails?.userProfiles[0].email;
                          });


                        }

                      },
                    ),
                    BlocListener<BookingStartedBloc, BookingStartedState>(
                      listener: (context, state) async {
                        if (state is BookingStartedError) {
                          bookingDialog(AppLocalizations.of(context)!.conCheck);
                        }
                        if (state is BookingStartedLoading) {
                          Icons.refresh;
                        }
                        if (state is BookingStartedDone) {
                          if (state.bookingStartedApiResponse?.bookingStartedData != null) {
                            bookingDialog(AppLocalizations.of(context)!.bookingStarted);
                            int? paymentId = state.bookingStartedApiResponse?.bookingStartedData?.paymentid;
                            String? bookingId = state.bookingStartedApiResponse?.bookingStartedData?.bookingid;
                            paymentid = paymentId;
                            bookingid = bookingId;

                            handleStartedPayment(paymentid ?? 0, bookingid);
                          } else {
                            setState(() {
                              _isButtonDisabled = false;
                            });
                            bookingdialogBox(context,AppLocalizations.of(context)!.bookingAlreadyExist);
                          }
                        }
                      },
                    ),
                    BlocListener<BookingConfirmBloc, BookingConfirmState>(
                      listener: (context, state) {
                        if (state is BookingConfirmDone) {
                          context.pushReplacementNamed(RouterPath.ticketPage,
                              queryParameters: {"bookingId": bookingid},
                              extra: {'showDialogText': true});
                          WidgetsBinding.instance?.addPostFrameCallback((_) async {
                            showBottomDialog2(context);
                            parkingSlotdialogBox(
                                context,
                                AppLocalizations.of(context)!.parkingSlot,
                                widget.parkingSpaceName,
                                AppLocalizations.of(context)!.gate);
                          });
                        } else {
                          if (state is BookingConfirmError) {
                            // Handle error state for BookingConfirmBloc
                            // Add your error handling logic here
                          }

                          if(state is ShowReviewDialogState){

                            print("Event Fired! Starting 10-second delay...");
                            // Track the start time
                            // DateTime startTime = DateTime.now();
                            // DateTime endTime = DateTime.now();
                            // Duration elapsedTime = endTime.difference(startTime);
                            // print("Elapsed time: ${elapsedTime.inSeconds} seconds");
                            // // RatingWidget();
                            // Future.delayed(Duration(seconds: 10), () {
                            //   WidgetsBinding.instance.addPostFrameCallback((_) async {
                            //   RatingDialog();
                            //   });
                            // });

                          }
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
                                _selectedTime = getNearestFutureMultipleOfFifteen(DateTime.now().toUtc().toLocal());
                              });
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

                                    setState(() {
                                      if (isSatisfiedType) {
                                        _selectedVehicle = vehicleDetail;

                                        Vehicle? primaryVehicle = vehicleDetail;
                                        String defaultVehicleType =
                                            primaryVehicle?.vehicleType ?? 'Car';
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
                                        detail?.typeDefByVehType(
                                            vehicleTypeToUse);
                                        if (typeDef != null) {
                                          setState(() {
                                            //  selectedUnitPrice = typeDef.unitForInitialDuration.price;
                                            // _selectedUnitEnd = typeDef.unitForInitialDuration.unitEnd;
                                            //  _unitType = state.preBookDetailsApiResponse?.getTariff?.tariffunit;

                                            selectedUnitPrice =
                                                detail?.getUnitPrice(
                                                    _selectedUnitEnd!,
                                                    vehicleTypeToUse);
                                            _selectedUnitEnd = _selectedUnitEnd;
                                            _unitType = state
                                                .preBookDetailsApiResponse
                                                ?.getTariff
                                                ?.tariffunit;
                                          });
                                        }
                                      } else {
                                        bookingdialogBox(
                                            context,
                                            AppLocalizations.of(context)!
                                                .vehicleNotApplicable);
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
                                DateTime.now().toUtc().toLocal()))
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
                                          // color: Theme.of(context).cardColor,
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
          }

          return const SizedBox();
        }),
        bottomNavigationBar: Visibility(
          visible: !combineDateTime(_selectedDate, _selectedTime)!
              .isBefore(getNearestFutureMultipleOfFifteen(DateTime.now().toUtc().toLocal())),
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
                  showBottomDialog(context);
                }
              }
            },
          ),
        ),
      ),
    );
  }

  void showBottomDialog(BuildContext context) {
    final snackBar = SnackBar(
      content: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.accTnC,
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

  void confirmPay(BuildContext context) {
    onBooking(context);
  }

  Future showBottomSheet(BuildContext context,
      void Function(int paymentid, String? bookingid) handleStartedPayment) async {
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext bottomSheetContext) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            color: Theme.of(context).cardTheme.color,
          ),
          //height: 120,
          height: 100,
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
                            return SizedBox();

                            //********commented due to UPI is showing razor pay,which needs to be corrected********
                            // return TextButton(
                            //   onPressed: () {
                            //     // onBooking(context);
                            //     Navigator.of(context, rootNavigator: true).pop();
                            //     paymentType = PaymentType.UPI;
                            //     confirmPay(context);
                            //   },
                            //   child: Text(
                            //     AppLocalizations.of(context)!.upi,
                            //     style: const TextStyle(
                            //       color: booking_green,
                            //       fontSize: 16,
                            //       fontWeight: FontWeight.w500,
                            //     ),
                            //     textAlign: TextAlign.center,
                            //   ),
                            // );
                          },
                          listener: (BuildContext context, BookingStartedState state) {},

                        ),
                      ],
                    ),
                    //********commented due to UPI is showing razor pay,which needs to be corrected********
                    // Row(
                    //   crossAxisAlignment: CrossAxisAlignment.center,
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     const SizedBox(
                    //       width: 5,
                    //     ),
                    //     Container(
                    //       height: 1,
                    //       width: MediaQuery.of(context).size.width - 40,
                    //       color: semiblackshade,
                    //     ),
                    //     const SizedBox(
                    //       width: 5,
                    //     )
                    //   ],
                    // ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.payment,  // Replace with the appropriate UPI icon if needed
                          color: booking_green,  // Set the color for the icon
                          size: 20,  // Set the size of the icon
                        ),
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
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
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

  Widget buildConditionalWidget(int index, PrebookDetailsState state) {
    List<UnitData> unitDataList = [];
    String? unitType;
    String? price;
    String unitEnd;
    if (state.preBookDetailsApiResponse?.getTariff != null) {
      unitType = state.preBookDetailsApiResponse?.getTariff?.details.unitType;
    }
    String? selectedVehicleType = _selectedVehicle?.vehicleType;
    Tariff? tariff = state.preBookDetailsApiResponse?.getTariff;
    if (tariff != null) {
      for (Typedef typeDef in tariff!.details.typeDefs) {
        if (typeDef.vehType == selectedVehicleType) {
          for (Unit unit in typeDef.unitValues.units) {
            if (unit.chargingMethod == 'Fixed') {
              price = unit.price;
              unitEnd = unit.unitEnd;
              unitDataList.add(UnitData(
                unitEnd: unitEnd,
                unitPrice: price,
                unitType: unitType ?? '',
              ));
            }
          }
        }
      }
    }

    return TimeAndDurationWidget(
      status: index == 0 ? 'booknow' : 'booklater',
      showDurationView: combineDateTime(_selectedDate, _selectedTime)!
          .isAfter(getNearestFutureMultipleOfFifteen(DateTime.now().toUtc().toLocal())) ||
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
      'name': 'Parkochi',

      'description': 'Pay for parking',
      'prefill': {'contact': phoneNo, 'email': emailId}
    };
    _razorpay.open(options);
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

  void parkingSlotdialogBox(
      BuildContext context, String message, parkingSpaceName, String message2) {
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
                          message + ' ' + parkingSpaceName + " " + message2,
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
                        print("button pressed");
                        Navigator.of(context).pop();
                        // Future.delayed(Duration(seconds: 10), () {
                        //   if (mounted) {
                        //     showDialog(
                        //       context: context,
                        //       builder: (context) {
                        //         return RatingDialog(); // Your custom dialog widget
                        //       },
                        //     );
                        //   }
                        // });// Close the dialog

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
}

class UnitData {
  final String unitEnd;
  final String unitPrice;
  final String unitType;

  UnitData(
      {required this.unitEnd, required this.unitPrice, required this.unitType});
}