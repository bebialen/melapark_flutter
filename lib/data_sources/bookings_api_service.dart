import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';
import 'package:winpark/models/notification_model.dart';


import '../core/constants/constants.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../models/getparkingspaces_model.dart';
part 'bookings_api_service.g.dart';

@RestApi(baseUrl: elvictoBaseUrl)
abstract class BookingsService {
  factory BookingsService(Dio dio) = _BookingsService;

  @GET('/api/usr_getcurbooking')
  Future<HttpResponse<BookingDetailsApiResponse>> getCurrentBookings({
    @Query("token") String? token,
  });

  @GET('/api/usr_getdashboarddetails')
  Future<HttpResponse<BookingApiResponse>> getParkingspace({
    @Query("token") String? token,
    @Query("lat") String? lat,
    @Query("lng") String? lng,
  });

  @GET('/api/usr_getcurnotification')
  Future<HttpResponse<NotificationApiResponse>> getNotification({
    @Query("token") String? token,
  });

  @GET('/api/usr_getprofiledetails')
  Future<HttpResponse<ProfileResponse>> getProfileDetails({
    @Query("token") String? token,
  });
  @GET('/api/usr_getmyvehdetails')
  Future<HttpResponse<VehicleResponse>> getVehicleDetails({
    @Query("token") String? token,
  });

  //parking spaceList
  @GET('/api/usr_getparkingspacelist')
  Future<HttpResponse<ParkingSpacesResponse>> getParkingSpaces({
    @Query("token") String? token,
    @Query("id") String? id,
    @Query("lat") String? lat,
    @Query("lng") String? lng,
  });
  //saveprofile
  @POST('/api/usr_saveprofile')
  Future<dynamic> editProfileDetails(
      @Body() Map<String, dynamic> body,
      );

  @POST('/api/usr_savevehdetails')
  Future<dynamic> saveVehicleDetails(
      @Body() Map<String, dynamic> body,
      );
}









