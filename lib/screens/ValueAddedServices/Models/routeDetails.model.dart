class RouteDetailsResponse {
  final String routeId;
  final String? routeName;
  final List<Trip> trips;

  RouteDetailsResponse({required this.routeId, required this.trips, required this.routeName});

  factory RouteDetailsResponse.fromJson(Map<String, dynamic> json) {
    return RouteDetailsResponse(
      routeId: json['route_id'],
      routeName: json['route_name'],
      trips: (json['trips'] as List<dynamic>)
          .map((tripJson) => Trip.fromJson(tripJson))
          .toList(),
    );
  }
}


class Trip {
  final String tripId;
  final String serviceId;
  final String? tripHeadsign;
  final int directionId;
  final String? shapeId;
  final List<Stop> stops;

  Trip({
    required this.tripId,
    required this.serviceId,
    this.tripHeadsign,
    required this.directionId,
    this.shapeId,
    required this.stops,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      tripId: json['trip_id'],
      serviceId: json['service_id'],
      tripHeadsign: json['trip_headsign'],
      directionId: json['direction_id'],
      shapeId: json['shape_id'],
      stops: (json['stops'] as List<dynamic>)
          .map((stopJson) => Stop.fromJson(stopJson))
          .toList(),
    );


  }
}
class Stop {
  final String stopId;
  final String? stopName;
  final double stopLat;
  final double stopLon;
  final String arrivalTime;
  final String departureTime;
  final int stopSequence;

  Stop({
    required this.stopId,
    this.stopName,
    required this.stopLat,
    required this.stopLon,
    required this.arrivalTime,
    required this.departureTime,
    required this.stopSequence,
  });

  factory Stop.fromJson(Map<String, dynamic> json) {
    return Stop(
      stopId: json['stop_id'],
      stopName: json['stop_name'],
      stopLat: json['stop_lat'].toDouble(),
      stopLon: json['stop_lon'].toDouble(),
      arrivalTime: json['arrival_time'],
      departureTime: json['departure_time'],
      stopSequence: json['stop_sequence'],
    );
  }
}