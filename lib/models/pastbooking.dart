import 'package:equatable/equatable.dart';

class PastBookingsModel extends Equatable {
  final int? paymentId;
  final String? bookingId;
  final String? fullname;
  final String? contact;
  final String? parkingNumber;
  final String? parkingLotName;
  final String? orgName;
  final String? locationName;
  final String? duration;
  final int? amount;
  final String? startDate;
  final String? endDate;

  const  PastBookingsModel({
    this.paymentId,
    this.bookingId,
    this.fullname,
    this.contact,
    this.parkingNumber,
    this.parkingLotName,
    this.orgName,
    this.locationName,
    this.duration,
    this.amount,
    this.startDate,
    this.endDate,
  });

  factory PastBookingsModel.fromJson(Map<String, dynamic> json) {
    return PastBookingsModel(
      paymentId: json['paymentid'],
      bookingId: json['bookingid'],
      fullname: json['fullname'],
      contact: json['contact'],
      parkingNumber: json['parkingnumber'],
      parkingLotName: json['parking_lot_name'],
      orgName: json['org_name'],
      locationName: json['locationname'],
      duration: json['duration'],
      amount: json['amount'],
      startDate: json['startdate'],
      endDate: json['enddate'],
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
      'duration': duration,
      'amount': amount,
      'startdate': startDate,
      'enddate': endDate,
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
    duration,
    amount,
    startDate,
    endDate,
  ];
}
