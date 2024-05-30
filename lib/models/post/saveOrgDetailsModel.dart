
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

  int get isValid {
    final List<dynamic> j = response[1];
    OrgResp resp =  OrgResp.fromJson(j[0]);
    return resp.valid;
  }

}

class OrgResp {
  int valid;
  String id;

  OrgResp({required this.valid, required this.id});

  factory OrgResp.fromJson(Map<String, dynamic> json) {
    return OrgResp(
      id: json['_id'],
      valid: json['valid'],

    );
  }
}

