class ParkingsListResponse {
  final bool status;
  final List<dynamic> response;

  ParkingsListResponse({required this.status, required this.response});

  factory ParkingsListResponse.fromJson(Map<String, dynamic> json) {
    return ParkingsListResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<ParkingsList> get parkings {
    final List<dynamic> parkingsJson = response[3];
    return parkingsJson.map((json) => ParkingsList.fromJson(json)).toList();
  }

  List<ParkingLotStatistics> get parkingLotStatistics {
    final List<dynamic> parkingLotStatsJson = response[1];
    return parkingLotStatsJson.map((json) => ParkingLotStatistics.fromJson(json)).toList();
  }

  ServerStatus get serverStatus {
    final dynamic serverStatusJson = response[5];
    return ServerStatus.fromJson(serverStatusJson);
  }
}

class ParkingsList {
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

  ParkingsList({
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

  factory ParkingsList.fromJson(Map<String, dynamic> json) {
    return ParkingsList(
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
