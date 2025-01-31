import 'post/log_code_model.dart';

class BookingsModel {
  final String? paymentId;
  final String bookingId;
  final String fullname;
  final String contact;
  final String? parkingNumber;
  final String parkingLotName;
  final String orgName;
  final String locationName;
  final String duration;
  final String amount;
  final String startDate;
  final String endDate;

  const BookingsModel({
    required this.paymentId,
    required this.bookingId,
    required this.fullname,
    required this.contact,
    required this.parkingNumber,
    required this.parkingLotName,
    required this.orgName,
    required this.locationName,
    required this.duration,
    required this.amount,
    required this.startDate,
    required this.endDate,
  });

  factory BookingsModel.fromJson(Map<String, dynamic> json) {

    return BookingsModel(
      paymentId: json['paymentid'].toString(),
      bookingId: json['bookingid'] ?? "",
      fullname: json['fullname'] ?? "",
      contact: json['contact'] ?? "",
      parkingNumber: json['parkingnumber'].toString() ?? "",
      parkingLotName: json['parking_lot_name'] ?? "",
      orgName: json['org_name'] ?? "",
      locationName: json['locationname'] ?? "",
      duration: json['duration'] ?? '',
      amount: json['amount'].toString() ?? "",
      startDate: json['startdate'] ?? "",
      endDate: json['enddate'] ?? "",
    );
  }
}

class PastBookingDetailsApiResponse {
  final bool status;
  final List<dynamic> response;

  PastBookingDetailsApiResponse({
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

  factory PastBookingDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return PastBookingDetailsApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<BookingsModel> get bookings {
    final List<dynamic> bookingJson = response[1];
    return bookingJson.map((json) => BookingsModel.fromJson(json)).toList();
  }
}
