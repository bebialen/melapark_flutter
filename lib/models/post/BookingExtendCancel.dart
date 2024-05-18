class BookingExtendCancelApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingExtendCancelApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingExtendCancelApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingExtendCancelApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

}