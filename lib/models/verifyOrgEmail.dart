class VerifyEmailModel {
  VerifyEmailModel({
    required this.status,
    required this.response,
  });

  factory VerifyEmailModel.fromJson(Map<String, dynamic> json) {
    return VerifyEmailModel(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }
  final bool status;
  final List<dynamic> response;
}
