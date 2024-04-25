class ParkingSpacesResponse {
  final bool status;
  final List<List<dynamic>> response;

  ParkingSpacesResponse({required this.status, required this.response});

  factory ParkingSpacesResponse.fromJson(Map<String, dynamic> json) {
    return ParkingSpacesResponse(
      status: json['Status'],
      response: (json['Response'] as List).map((element) => List<dynamic>.from(element)).toList(),
    );
  }
}

class Log {
  final int logCode;
  final String logMessage;

  Log({required this.logCode, required this.logMessage});

  factory Log.fromJson(Map<String, dynamic> json) {
    return Log(
      logCode: json['_logcode'],
      logMessage: json['_logmsg'],
    );
  }
}

class ParkingSpace {
  final String parkingSpaceName;
  final List<String> imageUrl;
  final String parkingSpaceId;
  final String distanceInKm;
  final List<String> vehicleType;
  final String vas;
  final String location;
  final double longitude;
  final double latitude;
  final dynamic availability;
  final dynamic about;
  final int carCount;
  final int bikeCount;

  ParkingSpace({
    required this.parkingSpaceName,
    required this.imageUrl,
    required this.parkingSpaceId,
    required this.distanceInKm,
    required this.vehicleType,
    required this.vas,
    required this.location,
    required this.longitude,
    required this.latitude,
    required this.availability,
    required this.about,
    required this.carCount,
    required this.bikeCount,
  });

  factory ParkingSpace.fromJson(Map<String, dynamic> json) {
    return ParkingSpace(
      parkingSpaceName: json['parkingspacename'],
      imageUrl: List<String>.from(json['imageurl']),
      parkingSpaceId: json['parkingspaceid'],
      distanceInKm: json['distanceinkm'],
      vehicleType: List<String>.from(json['vehicletype']),
      vas: json['vas'],
      location: json['location'],
      longitude: json['longitude'] != null ? json['longitude'].toDouble() : 0.0,
      latitude: json['latitude'] != null ? json['latitude'].toDouble() : 0.0,
      availability: json['availability'],
      about: json['about'],
      carCount: json['carcount'],
      bikeCount: json['bikecount'],
    );
  }
}

class ParkingLotStatistics {
  final String parkingLotName;
  final int carCount;
  final int bikeCount;

  ParkingLotStatistics({
    required this.parkingLotName,
    required this.carCount,
    required this.bikeCount,
  });

  factory ParkingLotStatistics.fromJson(Map<String, dynamic> json) {
    return ParkingLotStatistics(
      parkingLotName: json['parking_lot_name'],
      carCount: json['Car'],
      bikeCount: json['Bike'],
    );
  }
}

class ServerStatus {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  ServerStatus({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  factory ServerStatus.fromJson(Map<String, dynamic> json) {
    return ServerStatus(
      fieldCount: json['fieldCount'],
      affectedRows: json['affectedRows'],
      insertId: json['insertId'],
      serverStatus: json['serverStatus'],
      warningCount: json['warningCount'],
      message: json['message'],
      protocol41: json['protocol41'],
      changedRows: json['changedRows'],
    );
  }
}
