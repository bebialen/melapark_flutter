import 'dart:convert';

import 'post/log_code_model.dart';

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

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  Organization get organization {
    final dynamic json = response[1][0];
    return Organization.fromJson(json);
  }


  List<ParkingsList> get parkingSpaces {
    final List<dynamic> parkingsJson = response[2];
    return parkingsJson.map((json) => ParkingsList.fromJson(json)).toList();
  }

  List<ParkingLotStatistics> get parkingLotStatistics {
    final List<dynamic> parkingLotStatsJson = response[4];
    return parkingLotStatsJson
        .map((json) => ParkingLotStatistics.fromJson(json))
        .toList();
  }

  ServerStatus get serverStatus {
    final dynamic serverStatusJson = response[5];
    return ServerStatus.fromJson(serverStatusJson);
  }
}

class Organization {
  final String orgName;
  final String location;
  final double? longitude;
  final double? latitude;
  final String availability;
  final String? cancellation;
  final String? startTime;
  final String? endTime;

  Organization({
    required this.orgName,
    required this.location,
    this.longitude,
    this.latitude,
    required this.availability,
    this.cancellation,
    this.startTime,
    this.endTime,
  });

  factory Organization.fromJson(Map<String, dynamic> json) {
    return Organization(
      orgName: json['orgname'],
      location: json['location'],
      longitude: json['longitude']?.toDouble(),
      latitude: json['latitude']?.toDouble(),
      availability: json['availability'].replaceAll(r'\"', ''),
      cancellation: json['cancellation'],
      startTime: json['starttime'],
      endTime: json['endtime'],
    );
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
  final String displaytag;
  final int reservation;
  final String orgid;
  final String cancellation;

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
    required this.displaytag,
    required this.reservation,
    required this.orgid,
    required this.cancellation
  });

  factory ParkingsList.fromJson(Map<String, dynamic> json) {
    return ParkingsList(
      parkingSpaceName: json['parkingspacename'] ?? "",
      // imageUrl: json['imageurl'] != null
      //     ? List<String>.from(jsonDecode(json['imageurl'])
      //         .map((url) => url.toString())
      //         .toList())
      //     : [],
        imageUrl: json['imageurl'] != null
            ? List<String>.from(
            jsonDecode(json['imageurl'].replaceAll(r'\"', '').replaceAll(r'"', ''))
                .map((url) => url.toString())
                .toList())
        :[],
      parkingSpaceId: json['parkingspaceid'] ?? "",
      distanceInKm: json['distanceinkm'] ?? 0,
      vehicleType: json['vehicletype'] != null
          ? List<String>.from((json['vehicletype'] ?? "")
              .replaceAll(RegExp(r'[\[\]]'), '')
              .split(',')
              .map((e) => e.trim())
              .toList())
          : [],
      vas: json['vas'] ?? "",
      location: json['location'] ?? "",
      longitude: json['longitude'] != null ? json['longitude'].toDouble() : 0.0,
      latitude: json['latitude'] != null ? json['latitude'].toDouble() : 0.0,
      availability: json['availability'] ?? "",
      about: json['about'] ?? "",
      carCount: json['carcount'] ?? 0,
      bikeCount: json['bikecount'] ?? 0,
      displaytag: json['displaytag'] ?? "",
      reservation: json['reservation'] ?? 0,
      orgid: json['orgid'] ?? "",
      cancellation: json['cancellation'] ?? ""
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
