import 'post/log_code_model.dart';

class BookingDetails {
  final int paymentId;
  final String bookingId;
  final String fullname;
  final String contact;
  final String? parkingNumber;
  final String parkingLotName;
  final String orgName;
  final String locationName;
  final int isActive;
  final String duration;
  final int amount;
  final String startDate;
  final String endDate;
  final int openNow;
  final String sDate;

  BookingDetails({
    required this.paymentId,
    required this.bookingId,
    required this.fullname,
    required this.contact,
    this.parkingNumber,
    required this.parkingLotName,
    required this.orgName,
    required this.locationName,
    required this.isActive,
    required this.duration,
    required this.amount,
    required this.startDate,
    required this.endDate,
    required this.openNow,
    required this.sDate,
  });

  factory BookingDetails.fromJson(Map<String, dynamic> json) {
    return BookingDetails(
      paymentId: json['paymentid'],
      bookingId: json['bookingid'],
      fullname: json['fullname']??"",
      contact: json['contact'],
      parkingNumber: json['parkingnumber']??"",
      parkingLotName: json['parking_lot_name'],
      orgName: json['org_name'],
      locationName: json['locationname'],
      isActive: json['isactive'],
      duration: json['duration'],
      amount: json['amount'],
      startDate: json['startdate'],
      endDate: json['enddate'],
      openNow: json['opennow'],
      sDate: json['sdate'],
    );
  }
}

class BookingDetailsApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingDetailsApiResponse({
    required this.status,
    required this.response,
  });

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  factory BookingDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingDetailsApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<BookingDetails> get bookingDetails {
    if (response[0][0]['_logcode'].toString().endsWith('0')) {
      final List<dynamic> detailsJson = response[1];
      return detailsJson.map((json) => BookingDetails.fromJson(json)).toList();
    }
    return [];
  }
}
