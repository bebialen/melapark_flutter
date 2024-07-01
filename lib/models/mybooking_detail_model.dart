import 'post/log_code_model.dart';

class MyBookingDetailModel {
  final int? paymentId;
  final String? fullName;
  final String? contact;
  final String? parkingLotName;
  final String? orgName;
  final String? locationName;
  final String? duration;
  final double? amount;
  final String? token;
  final String? vehicleNo;
  final String? startDate;
  final String? endDate;
  final int? bbStatus;
  final String? sDate;
  final String? bookingStatus;
  final String? parkingNumber;
  final int? isActive;
  final int? openNow;
  final int? cancel;
  final int? cancelTime;
  final String? payId;
  final String? payType;
  final int? cancelFee;
  final int? isExtended;
  final double? extendAmount;
  final String? parkingSpaceId;
  final String? pnumber;
  final String? cancellation;

  MyBookingDetailModel({
    this.paymentId,
    this.fullName,
    this.contact,
    this.parkingLotName,
    this.orgName,
    this.locationName,
    this.duration,
    this.amount,
    this.token,
    this.vehicleNo,
    this.startDate,
    this.endDate,
    this.bbStatus,
    this.sDate,
    this.bookingStatus,
    this.parkingNumber,
    this.isActive,
    this.openNow,
    this.cancel,
    this.cancelTime,
    this.payId,
    this.payType,
    this.cancelFee,
    this.isExtended,
    this.extendAmount,
    this.parkingSpaceId,
    this.pnumber,
    this.cancellation,
  });

  factory MyBookingDetailModel.fromJson(Map<String, dynamic> json) {
    return MyBookingDetailModel(
      paymentId: json['paymentid'] as int?,
      fullName: json['fullname'] as String?,
      contact: json['contact'] as String?,
      pnumber: json['pnumber'] as String?,
      cancellation: json['cancellation'] as String?,
      parkingLotName: json['parking_lot_name'] as String?,
      orgName: json['org_name'] as String?,
      locationName: json['locationname'] as String?,
      duration: json['duration'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      token: json['token'] as String?,
      vehicleNo: json['vehicleno'] as String?,
      startDate: json['startdate'] as String?,
      endDate: json['enddate'] as String?,
      bbStatus: json['bbstatus'] as int?,
      sDate: json['sdate'] as String?,
      bookingStatus: json['bookingstatus'] as String?,
      parkingNumber: json['parkingnumber'] as String?,
      isActive: json['isactive'] as int?,
      openNow: json['opennow'] as int?,
      cancel: json['cancel'] as int?,
      cancelTime: json['canceltime'] as int?,
      payId: json['payid'] as String?,
      payType: json['paytype'] as String?,
      cancelFee: json['cancelfee'] as int?,
      isExtended: json['isextended'] as int?,
      extendAmount: (json['extendamount'] as num?)?.toDouble(),
      parkingSpaceId: json['parkingspaceid'] as String?,
    );
  }
}

class MyBookingDetailApiResponse {
  final bool status;
  final List<dynamic> response;

  MyBookingDetailApiResponse({
    required this.status,
    required this.response,
  });

  factory MyBookingDetailApiResponse.fromJson(Map<String, dynamic> json) {
    return MyBookingDetailApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  List<MyBookingDetailModel> get myBookingDetails {
    final bookingDetailsJson = response.length > 1 ? response[1] : [];

    return bookingDetailsJson is List<dynamic>
        ? bookingDetailsJson
            .map((json) => MyBookingDetailModel.fromJson(json))
            .toList()
        : [];
  }
}

class MyBookingDetails {
  final bool status;
  final List<MyBookingDetailModel> myBookingDetails;

  MyBookingDetails({
    required this.status,
    required this.myBookingDetails,
  });

  factory MyBookingDetails.fromJson(Map<String, dynamic> json) {
    return MyBookingDetails(
      status: json['Status'] ?? false,
      myBookingDetails: (json['Response'] as List<dynamic>?)
              ?.map((bookingJson) => MyBookingDetailModel.fromJson(bookingJson))
              .toList() ??
          [],
    );
  }
}
