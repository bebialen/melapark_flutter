class LoginModel {
  LoginModel({
    required this.status,
    required this.response,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }
  final bool status;
  final List<dynamic> response;
}
