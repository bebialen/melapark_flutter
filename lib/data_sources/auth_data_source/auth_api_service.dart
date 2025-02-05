import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:retrofit/retrofit.dart';
import 'package:parkochi/core/constants/constants.dart';
import 'package:parkochi/models/google_register_response.dart';
import 'package:parkochi/models/post/LoginModel.dart';
import 'package:parkochi/models/post/RegisterModel.dart';
import 'package:parkochi/models/verify_otp_response.dart';
part 'auth_api_service.g.dart';

@RestApi(baseUrl: elvictoBaseUrl)
abstract class AuthenticationService {
  factory AuthenticationService(Dio dio) = _AuthenticationService;

  @POST('/api/usr_logincheck')
  Future<HttpResponse<LoginModel>> loginUser({@Field("phone") String? phone});

  @POST('/api/usr_logout')
  Future<HttpResponse<LoginModel>> logoutUser({
      @Header("Authorization") String? token});

  @POST('/api/usr_verifyotp')
  Future<HttpResponse<VerifyOtpResponse>> verifyOtp({
    @Field("phone") String? phone,
    @Field("otp") String? otp,
  });

  @POST('/api/usr_register')
  Future<HttpResponse<RegisterModel>> registerUser({
    @Field("phone") String? phone,
    @Field("name") String? name,
    @Field("email") String? email,
  });

  @POST('/api/usr_registerfbandg')
  Future<HttpResponse<GoogleRegisterResponse>> registerGoogleUser({
    @Field("profileid") String? profileId,
    @Field("loginmethod") int? loginMethod,
    @Field("name") String? name,
    @Field("email") String? email,
    @Field("image") String? image,
  });
}
