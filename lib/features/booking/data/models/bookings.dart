
import 'package:winpark/features/booking/domain/entities/bookings.dart';

class BookingResponseModel {
  final bool status;
  final List<List<Map<String, dynamic>>> response;

  BookingResponseModel({
    required this.status,
    required this.response,
  });

  factory BookingResponseModel.fromJson(Map<String, dynamic> json) {
    return BookingResponseModel(
      status: json['Status'] ?? false,
      response: List<List<Map<String, dynamic>>>.from(json['Response']
          .map<List<Map<String, dynamic>>>((group) =>
              List<Map<String, dynamic>>.from(group.map<Map<String, dynamic>>(
                  (item) => Map<String, dynamic>.from(item))))),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Status': status,
      'Response': response.map<List<Map<String, dynamic>>>(
          (group) => group.map<Map<String, dynamic>>((item) => item).toList()).toList(),
    };
  }
}




class BookingsModel extends BookingsEntity {
  
  final int? paymentId;
  final String? bookingId;
  final String? fullname;
  final String? contact;
  final String? parkingNumber;
  final String? parkingLotName;
  final String? orgName;
  final String? locationName;
  final int? isActive;
  final String? duration;
  final int? amount;
  final String? startDate;
  final String? endDate;
  final int? openNow;
  final String? sDate;

  const BookingsModel({
    this.paymentId,
    this.bookingId,
    this.fullname,
    this.contact,
    this.parkingNumber,
    this.parkingLotName,
    this.orgName,
    this.locationName,
    this.isActive,
    this.duration,
    this.amount,
    this.startDate,
    this.endDate,
    this.openNow,
    this.sDate,
  }):super(paymentId: paymentId,bookingId: bookingId ,
    fullname:fullname,
    contact:contact,
    parkingNumber:parkingNumber,
    parkingLotName:parkingLotName,
    orgName:orgName,
    locationName:locationName,
    isActive:isActive,
    duration:duration,
    amount:amount,
    startDate:startDate,
    endDate:endDate,
    openNow:openNow,
    sDate:sDate);

  factory BookingsModel.fromJson(Map<String, dynamic> json ) {
    return BookingsModel(
      paymentId: json['paymentid'],
      bookingId: json['bookingid'],
      fullname: json['fullname'],
      contact: json['contact'],
      parkingNumber: json['parkingnumber'],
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

  Map<String, dynamic> toJson() {
    return {
      'paymentid': paymentId,
      'bookingid': bookingId,
      'fullname': fullname,
      'contact': contact,
      'parkingnumber': parkingNumber,
      'parking_lot_name': parkingLotName,
      'org_name': orgName,
      'locationname': locationName,
      'isactive': isActive,
      'duration': duration,
      'amount': amount,
      'startdate': startDate,
      'enddate': endDate,
      'opennow': openNow,
      'sdate': sDate,
    };
  }
}
