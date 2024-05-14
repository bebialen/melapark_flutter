
class SaveOrgDetailsApiResponse {
  final bool status;
  final List<dynamic> response;

  SaveOrgDetailsApiResponse({
    required this.status,
    required this.response,
  });

  factory SaveOrgDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return SaveOrgDetailsApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<Map<String, dynamic>> get logCodes {
    return response[0];
  }
}

