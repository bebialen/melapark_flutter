part of 'auth_api_service.dart';


class _authenticationService implements AuthenticationService{
  _authenticationService(this._dio) {
    baseUrl ??= 'https://pubapi.winpark.elvicto.in';
  }
  final Dio _dio;

  String? baseUrl;

  @override
  Future<HttpResponse<LoginModel>> loginUser({String? phone}) {
    // TODO: implement loginUser
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<RegisterModel>> registerUser({String? phone, String? name, String? email}) {
    // TODO: implement registerUser
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<VerifyOtpModel>> verifyOtp({String? phone, String? otp}) {
    // TODO: implement verifyOtp
    throw UnimplementedError();
  }
}