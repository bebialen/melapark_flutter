import 'package:winpark/blocks/getorgdetails/remote_getorgdetails_event.dart';
import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/notification_model.dart';


import '../core/constants/constants.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../models/getcompanydetailsmodel.dart';
import '../models/getenterprisedetailsmodel.dart';
import '../models/getorgdetailsmodel.dart';
import '../models/pastbooking_model.dart';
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

  @GET('/api/usr_getpastbooking')
  Future<HttpResponse<PastBookingDetailsApiResponse>> getPastBookings({
    @Query("token") String? token,
  });

  @GET('/api//usr_getmyorgdetails')
  Future<HttpResponse<GetOrgDetailsApiResponse>> getOrgDetails({
    @Query("token") String? token,
  });


  @GET('/api//usr_getenterprise')
  Future<HttpResponse<GetEnterpriseDetailsApiResponse>> getEnterpriseDetails({
    @Query("token") String? token,
  });

  @GET('/api//usr_getcompanyname')
  Future<HttpResponse<GetCompanyDetailsApiResponse>> getCompanyDetails({
    @Query("token") String? token,
    @Query("orgid") String? orgid,
  });

}
