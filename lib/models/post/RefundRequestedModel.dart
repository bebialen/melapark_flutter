

class RefundRequestedApiResponse {
  final bool status;
  final List<dynamic> response;

  RefundRequestedApiResponse({
    required this.status,
    required this.response,
  });

  factory RefundRequestedApiResponse.fromJson(Map<String, dynamic> json) {
    return RefundRequestedApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

}