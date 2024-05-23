import 'package:winpark/models/GetProfileDetails.dart';
import 'package:winpark/models/booking_detail_model.dart';
import 'package:winpark/models/booking_model.dart';
import 'package:winpark/models/get_vehicledetails_model.dart';
import 'package:winpark/models/notification_model.dart';
import 'package:winpark/models/post/BookingCancelModel.dart';
import 'package:winpark/models/post/BookingConfirmModel.dart';
import 'package:winpark/models/post/sendOtp_model.dart';
import 'package:winpark/models/post/updatePhoneNumber_model.dart';
import 'package:winpark/models/pre_book_details.dart';
import 'package:winpark/models/pre_book_timing.dart';

import '../core/constants/constants.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../models/extend_book_details.dart';
import '../models/getcompanydetailsmodel.dart';
import '../models/getenterprisedetailsmodel.dart';
import '../models/getorgdetailsmodel.dart';
import '../models/mybooking_detail_model.dart';
import '../models/pastbooking_model.dart';

import '../models/getparkingslist_model.dart';
import '../models/post/BookingExtendCancel.dart';
import '../models/post/BookingExtendConfirm.dart';
import '../models/post/BookingExtendStarted.dart';
import '../models/post/BookingStartedModel.dart';
import '../models/post/DeleteOrgDetailsmodel.dart';
import '../models/post/RefundRequestedModel.dart';
import '../models/post/saveOrgDetailsModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
part 'bookings_api_service.g.dart';

@RestApi(baseUrl: elvictoBaseUrl)
abstract class BookingsService {
  factory BookingsService(Dio dio) = _BookingsService;

  @GET('/api/usr_getcurbooking')
  Future<HttpResponse<BookingDetailsApiResponse>> getCurrentBookings({
    @Query("token") String? token,
  });

//main page parking-space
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

//profile info page
  @GET('/api/usr_getprofiledetails')
  Future<HttpResponse<ProfileResponse>> getProfileDetails({
    @Query("token") String? token,
  });

  //vehicle edit page
  @GET('/api/usr_getmyvehdetails')
  Future<HttpResponse<VehicleResponse>> getVehicleDetails({
    @Query("token") String? token,
  });

  //mybookingpage
  @GET('/api/usr_getpastbooking')
  Future<HttpResponse<PastBookingDetailsApiResponse>> getPastBookings({
    @Query("token") String? token,
  });

//Alans territory dont come in;':)'

  //parking spaceList
  @GET('/api/usr_getparkingspacelist')
  Future<HttpResponse<ParkingsListResponse>> getParkingsList({
    @Query("token") String? token,
    @Query("id") String? orgId,
    @Query("lat") String? lat,
    @Query("lng") String? lng,
  });

  @GET('/api//usr_getmyorgdetails')
  Future<HttpResponse<GetOrgDetailsApiResponse>> getOrgDetails({
    @Query("token") String? token,
  });

  @GET('/api//usr_getenterprise')
  Future<HttpResponse<GetEnterpriseDetailsResponse>> getEnterpriseDetails({
    @Query("token") String? token,
  });

  @GET('/api//usr_getcompanyname')
  Future<HttpResponse<GetCompanyDetailsApiResponse>> getCompanyDetails({
    @Query("token") String? token,
    @Query("orgid") String? orgid,
  });

  @GET('/api/usr_getprebookdetails')
  Future<HttpResponse<PreBookDetailsApiResponse>> getPreBookDetails(
      {@Query("token") String? token,
        @Query("parkingspaceid") String? parkingSpaceId});

  @GET('/api/usr_getprebooktiming')
  Future<HttpResponse<PrebookTimingApiResponse>> getPrebookTiming({
    @Query("token") String? token,
    @Query("token") String? parkingspaceid,
    @Query("token") String? curdate,
  });

  @POST('/api/usr_saveprofile')

  Future<dynamic> editProfileDetails(
      @Body() Map<String, dynamic> body,
      );

  //update phone number

  @POST('/api/usr_sendotp')
  Future<HttpResponse<SendOtpResponse>>sendOtp(
      {
        @Field("token") String? token,
        @Field("phone") String? phone,

      });
  @POST('/api/usr_updatephone')
  Future<HttpResponse<UpdatePhoneNumberResponse>>updatePhoneNumber(
      {
        @Field("token") String? token,
        @Field("phone") String? phoneNumber,
        @Field("otp") String? otp,

      });

  //save vehicle details

  @POST('/api/usr_savevehdetails')
  Future<HttpResponse<SaveVehicleDetailsResponse>> saveVehicleDetails({
    @Field("token") String? token,
    @Field("vehtype") String? vehtype,
    @Field("segment") String? segment,
    @Field("vehno") String? vehno,
    @Field("isprimary") int? isprimary,
    @Field("isowner") int? isowner,
// <<<<<<< HEAD
    @Field("edit") int? edit,
    @Field("id") int? id,

// =======
//     @Field('edit') int? edit,
//     @Field('id') int? id,
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
    // @Field("isverified") String? isverified
    // @Field("vehmake") String? vehmake,
    // @Field("vehmodel") String? vehmodel,r
    //  @Field("vehcolor") String? vehcolor,
  });

  @POST('/api/usr_deletevehdetails')
  Future<HttpResponse<DeleteVehicleDetailsResponse>> deleteVehicleDetails({
    @Field("token") String? token,
    @Field("id") int? id,
  });

  // "token": tokenKey,
  // "vehtype": "Car",
  // "vehno": "jk2323",
  // "vehmake":"Sedan",
  // "vehmodel": "Corolla",

//   @POST('/api/usr_savevehdetails')
//   Future<HttpResponse<SaveVehicleDetailsResponse>> saveVehicleDetails(
//     @Body() Map<String, dynamic> body,
//   );

// @POST('/api/usr_bookingstarted')
// Future<dynamic> bookingStarted(
//   @Body() Map<String, dynamic> body,
// );

  @POST('/api/usr_bookingstarted')
  Future<HttpResponse<BookingStartedApiResponse>> bookingStarted({
    @Field("token") String? token,
    @Field("parkingspaceid") String? parkingspaceid,
    @Field('vehid') String? vehid,
    @Field('bookdate') String? bookingdate,
    @Field('booktime') String? bookingtime,
    @Field('duration') String? duration,
    @Field('amount') String? amount,
  });

  @POST('/api/usr_bookingconfirm')
  Future<HttpResponse<BookingConfirmApiResponse>> bookingConfirm(
      {@Field("token") String? token,
        @Field("bookingid") String? bookingid,
        @Field("paymentid") int? paymentid,
        @Field("payid") String? razorpayid,
        @Field('amount') double? amount,
        @Field('paytype') String? paytype});

  @POST('/api/usr_bookingcancel')
  Future<HttpResponse<BookingCancelApiResponse>> bookingCancel({
    @Field("token") String? token,
    @Field("bookingid") String? bookingid,
    @Field("paymentid") String? paymentid,
    @Field("razorpayid") String? razorpayid,
  });

  @POST('/api/usr_extendstarted')
  Future<HttpResponse<BookingExtendStartedApiResponse>> bookingExtendStarted({
    @Field("token") String? token,
    @Field('bookingid') String? bookingid,
    @Field('duration') String? duration,
    @Field('amount') String? amount,
  });
  @POST('/api/usr_extendconfirm')
  Future<HttpResponse<BookingExtendConfirmApiResponse>> bookingExtendConfirm(
      {@Field("token") String? token,
        @Field("bookingid") String? bookingid,
        @Field("razorpayid") String? razorpayid,
        @Field("paymentid") int? paymentid,
        @Field('duration') String? duration,
        @Field('paytype') String? paytype
      });

  @POST('/api/usr_extendcancel')
  Future<HttpResponse<BookingExtendCancelApiResponse>> bookingExtendCancel({
    @Field("token") String? token,
    @Field("bookingid") String? bookingid,
    @Field("paymentid") String? paymentid,
    @Field("duration") String? duration,
  });

  @POST('/api/usr_refundrequested')
  Future<HttpResponse<RefundRequestedApiResponse>> refundRequested({
    @Field("token") String? token,
    @Field("bookingid") String? bookingid,
    @Field("payid") String? payid,
    @Field("amount") String? amount,
    @Field("charges") String? charges,
    @Field("canceltime") String? canceltime,
  });

  @POST('/api/usr_saveorgdetails')
  Future<HttpResponse<SaveOrgDetailsApiResponse>> saveOrgDetails({
    @Field("token") String? token,
    @Field("orgid") String? orgid,
    @Field('email') String? email,
    @Field('empid') String? empid,
    @Field('compid') int? compid,
    @Field('edit') int? edit,
    @Field('id') int? id,
  });

  @POST('/api/usr_deleteorgdetails')
  Future<HttpResponse<DeleteOrgDetailsResponse>> deleteOrgDetails({
    @Field("token") String? token,
    @Field('id') int? id,
  });

  @GET('/api/usr_getbookingdetails')
  Future<HttpResponse<MyBookingDetailApiResponse>> getMyBookingDetail(
      {@Query("token") String? token, @Query("bookingid") String? bookingid});

  @GET('/api/usr_getextendbookdetails')
  Future<HttpResponse<ExtendBookDetailsApiResponse>> extendBookings(
      {@Query("token") String? token, @Query("bookingid") String? bookingid});
}
