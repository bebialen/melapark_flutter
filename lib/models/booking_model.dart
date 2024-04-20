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

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id'],
      orgname: json['orgname'],
      location: json['location'],
      longitude: json['longitude'],
      latitude: json['latitude'],
      vehicletype: List<String>.from(json['vehicletype'] ?? []),
      reservation: json['reservation'],
      count: json['count'],
      distanceinkm: json['distanceinkm'],
      availability: json['availability'],
      orgType: json['org_type'],
      displaytag: json['displaytag'],
      phone: json['phone'],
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
  final List<List<dynamic>> response;
  final Map<String, dynamic> serverInfo;

  BookingApiResponse({
    required this.status,
    required this.response,
    required this.serverInfo,
  });

  factory BookingApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingApiResponse(
      status: json['Status'],
      response: (json['Response'] as List)
          .map((item) => List<dynamic>.from(item))
          .toList(),
      serverInfo: json['serverInfo'],
    );
  }
}
