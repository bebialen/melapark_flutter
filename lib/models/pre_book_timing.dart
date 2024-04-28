class PrebookTimingApiResponse {
  final bool status;
  final List<dynamic> response;

  PrebookTimingApiResponse({required this.status, required this.response});

  factory PrebookTimingApiResponse.fromJson(Map<String, dynamic> json) {
    return PrebookTimingApiResponse(
        status: json['Status'], response: List<dynamic>.from(json['Response']));
  }
}
