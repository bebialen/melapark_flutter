
class BookingExtendConfirmApiResponse {
  final bool status;
  final List<dynamic> response;

  BookingExtendConfirmApiResponse({
    required this.status,
    required this.response,
  });

  factory BookingExtendConfirmApiResponse.fromJson(Map<String, dynamic> json) {
    return BookingExtendConfirmApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

}