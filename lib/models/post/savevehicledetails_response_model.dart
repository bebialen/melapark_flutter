//Save Vehicle details
class SaveVehicleDetailsResponse {
  final bool status;
  final List<dynamic> response;
  // final ResponseDetails details;

  SaveVehicleDetailsResponse({
    required this.status,
    required this.response,
    // required this.details,
  });

  factory SaveVehicleDetailsResponse.fromJson(Map<String, dynamic> json) {
    return SaveVehicleDetailsResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
      // details: ResponseDetails.fromJson(json['Response'].last),
    );
  }

  List<Map<String, dynamic>> get logCodes {
    return response[0];
  }
}



//delete vehicle details



class DeleteVehicleDetailsResponse {
  final bool status;
  final List<dynamic> response;
  // final ResponseDetails details;

  DeleteVehicleDetailsResponse({
    required this.status,
    required this.response,
    // required this.details,
  });

  factory DeleteVehicleDetailsResponse.fromJson(Map<String, dynamic> json) {
    return DeleteVehicleDetailsResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
      // details: ResponseDetails.fromJson(json['Response'].last),
    );
  }

  List<Map<String, dynamic>> get logCodes {
    return response[0];
  }
}


