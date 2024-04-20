

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:winpark/features/getprofiledetails/data/models/GetProfileDetails.dart';
import '../../../../../core/constants/notificationconstants.dart';


@RestApi(baseUrl: BaseUrl)
abstract class GetProfileDetailsApiService {
  factory GetProfileDetailsApiService(Dio dio) = _GetProfileDetailsApiService;

  @GET('/api/usr_getprofiledetails')
  Future<HttpResponse<List<GetProfileDetailsModel>>> getProfileDetails({
    @Query("token") String? token,
  });
}
