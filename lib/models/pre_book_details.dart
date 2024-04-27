class PreBookDetailsApiResponse {
  final bool status;
  final List<dynamic> response;

  PreBookDetailsApiResponse({
    required this.status,
    required this.response,
  });

  factory PreBookDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return PreBookDetailsApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<Vehicle> get vehicleDetails {
    final List<dynamic> detailsJson = response[1];
    return detailsJson.map((json) => Vehicle.fromJson(json)).toList();
  }

  DataValue get getDataValue {
    final dynamic dataValueJson = response[5][0];
    return DataValue.fromJson(dataValueJson);
  }

  Contact get getContact {
    final dynamic contactJson = response[3][0];
    return Contact.fromJson(contactJson);
  }

  CurAvail get getCurAvail {
    final dynamic curAvailjson = response[6][0];
    return CurAvail.fromJson(curAvailjson);
  }
}

class Vehicle {
  final int id;
  final String vehicleNo;
  final String vehicleType;
  final String segment;
  final int isPrimary;

  Vehicle({
    required this.id,
    required this.vehicleNo,
    required this.vehicleType,
    required this.segment,
    required this.isPrimary,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      vehicleNo: json['vehicleno'],
      vehicleType: json['vehicletype'],
      segment: json['segment'],
      isPrimary: json['isprimary'],
    );
  }
}

class Contact {
  final String phone;
  final String email;

  Contact({
    required this.phone,
    required this.email,
  });

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      phone: json['phone'],
      email: json['email'],
    );
  }
}

class DataValue {
  final String datavalue;

  DataValue({
    required this.datavalue,
  });

  factory DataValue.fromJson(Map<String, dynamic> json) {
    return DataValue(
      datavalue: json['datavalue'],
    );
  }
}

class CurAvail {
  final int curavail;

  CurAvail({
    required this.curavail,
  });

  factory CurAvail.fromJson(Map<String, dynamic> json) {
    return CurAvail(
      curavail: json['curavail'],
    );
  }
}
