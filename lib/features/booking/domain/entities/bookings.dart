import 'package:equatable/equatable.dart';

class BookingsEntity extends Equatable {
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

  const BookingsEntity({
    required this.paymentId,
    required this.bookingId,
    required this.fullname,
    required this.contact,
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
    this.parkingNumber,
  });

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
        sDate,
      ];
}
