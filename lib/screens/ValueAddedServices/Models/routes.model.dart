class RouteModel {
  final String? routeId;
  // final String? agencyId;
  final String routeShortName;
  final String routeLongName;
  // final int routeType;
  final String? arrivalTime; // <-- new field (nullable)

  RouteModel({
    required this.routeId,
    // required this.agencyId,
    required this.routeShortName,
    required this.routeLongName,
    // required this.routeType,
    this.arrivalTime, // <-- include in constructor
  });

  factory RouteModel.fromJson(Map<String, dynamic> json) {
    return RouteModel(
      routeId: json['route_id'],
      // agencyId: json['agency_id'],
      routeShortName: json['route_short_name'],
      routeLongName: json['route_long_name'],
      // routeType: json['route_type'],
      arrivalTime: json['arrival_time'], // <-- parse from JSON
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'route_id': routeId,
      // 'agency_id': agencyId,
      'route_short_name': routeShortName,
      'route_long_name': routeLongName,
      // 'route_type': routeType,
      'arrival_time': arrivalTime, // <-- include in output
    };
  }
}