import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/parkingspace.dart';
import 'package:winpark/models/notification.dart';

import '../models/bookings.dart';

import '../core/constants/constants.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'bookings_api_service.g.dart';

@RestApi(baseUrl: elvictoBaseUrl)
abstract class BookingsService {
  factory BookingsService(Dio dio) = _BookingsService;

  @GET('/api/usr_getcurbooking')
  Future<HttpResponse<List<BookingsModel>>> getCurrentBookings({
    @Query("token") String? token,
    //implementing query parameters
  });

  @GET('/api/usr_getdashboarddetails')
  Future<HttpResponse<List<ParkingspaceModel>>> getParkingspace({
    @Query("token") String? token,
    @Query("lat") String? lat,
    @Query("lng") String? lng,
  });

  @GET('/api/usr_getcurnotification')
  Future<HttpResponse<List<NotificationModel>>> getNotification({
    @Query("token") String? token,
  });

  @GET('/api/usr_getprofiledetails')
  Future<HttpResponse<List<GetProfileDetailsModel>>> getProfileDetails({
    @Query("token") String? token,
  });
}
