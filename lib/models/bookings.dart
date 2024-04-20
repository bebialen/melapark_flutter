import 'package:equatable/equatable.dart';

class BookingsModel extends Equatable {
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
  });

  factory BookingsModel.fromJson(Map<String, dynamic> json) {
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

  @override
  List<Object?> get props => [
        paymentId,
        bookingId,
        fullname,
        contact,
        parkingNumber,
        parkingLotName,
        orgName,
        locationName,
        isActive,
        duration,
        amount,
        startDate,
        endDate,
        openNow,
        sDate
      ];
}
