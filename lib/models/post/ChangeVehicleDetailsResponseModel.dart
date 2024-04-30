class ChangeVehicleDetailsResponse {
  bool status;
  List<List<Map<String, dynamic>>> response;

  ChangeVehicleDetailsResponse({required this.status, required this.response});

  factory ChangeVehicleDetailsResponse.fromJson(Map<String, dynamic> json) {
    return ChangeVehicleDetailsResponse(
        status: json['Status'],
        response: List<List<Map<String, dynamic>>>.from(json['Response'].map<List<Map<String, dynamic>>>((item) => List<Map<String, dynamic>>.from(item.map<Map<String, dynamic>>((subItem) => Map<String, dynamic>.from(subItem))))));

  }

  List<Map<String, dynamic>> get logCodes {
    return response[0];
  }

  Map<String, dynamic> get sendOTP {
    return response[1][0];
  }

  List<Map<String, dynamic>> get serverStatus {
    return response[2];
  }
}