
class ProfileUpdateRequest {
  final String token;
  final String fullname;
  final String email;
  final String imgurl;

  ProfileUpdateRequest({
    required this.token,
    required this.fullname,
    required this.email,
    required this.imgurl,
  });

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'fullname': fullname,
      'email': email,
      'imgurl': imgurl,
    };
  }
}
