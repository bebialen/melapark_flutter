

class BookingCancelApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingCancelApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingCancelApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingCancelApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

}
