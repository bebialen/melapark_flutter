

class BookingConfirmApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingConfirmApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingConfirmApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingConfirmApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

}
