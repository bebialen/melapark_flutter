import 'post/log_code_model.dart';

class Organization {
  final String id;
  final String orgname;
  final String location;
  final double? longitude;
  final double? latitude;
  final List<String>? vehicletype;
  final int reservation;
  final int count;
  final String distanceinkm;
  final int availability;
  final String orgType;
  final String displaytag;
  final String phone;

  Organization({
    required this.id,
    required this.orgname,
    required this.location,
    this.longitude,
    this.latitude,
    this.vehicletype,
    required this.reservation,
    required this.count,
    required this.distanceinkm,
    required this.availability,
    required this.orgType,
    required this.displaytag,
    required this.phone,
  });

  factory Organization.fromJson(Map<String, dynamic> map) {
    return Organization(
      id: map['id'],
      orgname: map['orgname'],
      location: map['location'],
      longitude: map['longitude'],
      latitude: map['latitude'],
      vehicletype: List<String>.from((map['vehicletype'] ?? "")
          .replaceAll(RegExp(r'[\[\]]'), '')
          .split(',')
          .map((e) => e.trim())
          .toList()),
      reservation: map['reservation'],
      count: map['count'],
      distanceinkm: map['distanceinkm'],
      availability: map['availability'],
      orgType: map['org_type'],
      displaytag: map['displaytag'],
      phone: map['phone'],
    );
  }
}

class PhoneVehVerification {
  final int phoneverified;
  final int vehverified;

  PhoneVehVerification(
      {required this.phoneverified, required this.vehverified});

  factory PhoneVehVerification.fromJson(Map<String, dynamic> json) {
    return PhoneVehVerification(
      phoneverified: json['phoneverified'],
      vehverified: json['vehverified'],
    );
  }
}

class Booking {
  final String id;
  final int booking;

  Booking({required this.id, required this.booking});

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      booking: json['booking'],
    );
  }
}

class BookingApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingApiResponse({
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

  factory BookingApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<Booking> get bookings {
    final List<dynamic> bookingJson = response[3];
    return bookingJson.map((json) => Booking.fromJson(json)).toList();
  }

  List<Organization> get organizations {
    final List<dynamic> orgJson = response[1];
    return orgJson.map((json) => Organization.fromJson(json)).toList();
  }

  PhoneVehVerification get phoneVehVerification {
    final dynamic json = response[2][0];
    return PhoneVehVerification.fromJson(json);
  }
}
