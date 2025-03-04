import 'package:parkochi/models/GetProfileDetails.dart';
import 'package:parkochi/models/booking_detail_model.dart';
import 'package:parkochi/models/booking_model.dart';
import 'package:parkochi/models/get_vehicledetails_model.dart';
import 'package:parkochi/models/notification_model.dart';
import 'package:parkochi/models/post/BookingCancelModel.dart';
import 'package:parkochi/models/post/BookingConfirmModel.dart';
import 'package:parkochi/models/post/sendOtp_model.dart';
import 'package:parkochi/models/post/updatePhoneNumber_model.dart';
import 'package:parkochi/models/pre_book_details.dart';
import 'package:parkochi/models/pre_book_timing.dart';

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
import '../models/post/deleteVehicleDetailsModel.dart';
import '../models/post/saveOrgDetailsModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
part 'bookings_api_service.g.dart';

@RestApi(baseUrl: elvictoBaseUrl)
abstract class BookingsService {
  factory BookingsService(Dio dio) = _BookingsService;

  @GET('/api/usr_getcurbooking')
  Future<HttpResponse<BookingDetailsApiResponse>> getCurrentBookings({
    @Header("Authorization") String? token,
  });

//main page parking-space
  @GET('/api/usr_getdashboarddetails')
  Future<HttpResponse<BookingApiResponse>> getParkingspace({
    // @Query("token") String? token,
    @Header("Authorization") String? token,
    @Query("lat") String? lat,
    @Query("lng") String? lng,
  });

  @GET('/api/usr_getcurnotification')
  Future<HttpResponse<NotificationApiResponse>> getNotification({
    @Header("Authorization") String? token,
  });

//profile info page
  @GET('/api/usr_getprofiledetails')
  Future<HttpResponse<ProfileResponse>> getProfileDetails({
    @Header("Authorization") String? token,
  });

  //vehicle edit page
  @GET('/api/usr_getmyvehdetails')
  Future<HttpResponse<VehicleResponse>> getVehicleDetails({
    @Header("Authorization") String? token,
  });

  //mybookingpage
  @GET('/api/usr_getpastbooking')
  Future<HttpResponse<PastBookingDetailsApiResponse>> getPastBookings({
    @Header("Authorization") String? token,
  });

//Alans territory dont come in;':)'

  //parking spaceList
  @GET('/api/usr_getparkingspacelist')
  Future<HttpResponse<ParkingsListResponse>> getParkingsList({
    @Header("Authorization") String? token,
    @Query("id") String? orgId,
    @Query("lat") String? lat,
    @Query("lng") String? lng,
  });

  @GET('/api//usr_getmyorgdetails')
  Future<HttpResponse<GetOrgDetailsApiResponse>> getOrgDetails({
    @Header("Authorization") String? token,
  });

  @GET('/api//usr_getenterprise')
  Future<HttpResponse<GetEnterpriseDetailsResponse>> getEnterpriseDetails({
    @Header("Authorization") String? token,
  });

  @GET('/api//usr_getcompanyname')
  Future<HttpResponse<GetCompanyDetailsApiResponse>> getCompanyDetails({
    @Header("Authorization") String? token,
    @Query("orgid") String? orgid,
  });

  @GET('/api/usr_getprebookdetails')
  Future<HttpResponse<PreBookDetailsApiResponse>> getPreBookDetails(
      {@Header("Authorization") String? token,
      @Query("parkingspaceid") String? parkingSpaceId});

  @GET('/api/usr_getprebooktiming')
  Future<HttpResponse<PrebookTimingApiResponse>> getPrebookTiming({
    @Header("Authorization") String? token,
    @Query("token") String? parkingspaceid,
    @Query("token") String? curdate,
  });

  @POST('/api/usr_saveprofile')
  Future<dynamic> editProfileDetails(
    @Body() Map<String, dynamic> body,
    @Header("Authorization") String? token,
  );

  // @POST('/api/usr_saveprofile')
  // Future<HttpResponse<EditProfileDetailsResponseModel>> editProfileDetails(
  //     {@Field("fullname") String? fullname,
  //       @Field("imgurl") String? imgurl ,
  //       @Field("email") String? email,
  //       @Field("address") String? address,
  //       @Header("Authorization") String? token,
  //
  //     }
  //     );

  //update phone number

  @POST('/api/usr_sendotp')
  Future<HttpResponse<SendOtpResponse>> sendOtp({
    @Header("Authorization") String? token,
    @Field("phone") String? phone,
  });
  @POST('/api/usr_updatephone')
  Future<HttpResponse<UpdatePhoneNumberResponse>> updatePhoneNumber({
    @Header("Authorization") String? token,
    @Field("phone") String? phoneNumber,
    @Field("otp") String? otp,
  });

  //save vehicle details

  @POST('/api/usr_savevehdetails')
  Future<HttpResponse<SaveVehicleDetailsResponse>> saveVehicleDetails({
    @Header("Authorization") String? token,
    @Field("vehtype") String? vehtype,
    @Field("segment") String? segment,
    @Field("vehno") String? vehno,
    @Field("isdefault") int? isprimary,
    @Field("isowner") int? isowner,
    @Field("edit") int? edit,
    @Field("id") int? id,
  });

  @POST('/api/usr_deletevehdetails')
  Future<HttpResponse<DeleteVehicleDetailsResponse>> deleteVehicleDetails({
    @Header("Authorization") String? token,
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
    @Header("Authorization") String? token,
    @Field("parkingspaceid") String? parkingspaceid,
    @Field('vehid') String? vehid,
    @Field('bookdate') String? bookingdate,
    @Field('booktime') String? bookingtime,
    @Field('duration') String? duration,
    @Field('amount') String? amount,
  });

  @POST('/api/usr_bookingconfirm')
  Future<HttpResponse<BookingConfirmApiResponse>> bookingConfirm(
      {@Header("Authorization") String? token,
      @Field("bookingid") String? bookingid,
      @Field("paymentid") int? paymentid,
      @Field("payid") String? razorpayid,
      @Field('amount') double? amount,
      @Field('paytype') String? paytype});

  @POST('/api/usr_bookingcancel')
  Future<HttpResponse<BookingCancelApiResponse>> bookingCancel({
    @Header("Authorization") String? token,
    @Field("bookingid") String? bookingid,
    @Field("paymentid") String? paymentid,
    @Field("razorpayid") String? razorpayid,
  });

  @POST('/api/usr_extendstarted')
  Future<HttpResponse<BookingExtendStartedApiResponse>> bookingExtendStarted({
    @Header("Authorization") String? token,
    @Field('bookingid') String? bookingid,
    @Field('duration') String? duration,
    @Field('amount') String? amount,
  });
  @POST('/api/usr_extendconfirm')
  Future<HttpResponse<BookingExtendConfirmApiResponse>> bookingExtendConfirm(
      {@Header("Authorization") String? token,
      @Field("bookingid") String? bookingid,
      @Field("payid") String? razorpayid,
      @Field("paymentid") int? paymentid,
      @Field('duration') String? duration,
      @Field('paytype') String? paytype});

  @POST('/api/usr_extendcancel')
  Future<HttpResponse<BookingExtendCancelApiResponse>> bookingExtendCancel({
    @Header("Authorization") String? token,
    @Field("bookingid") String? bookingid,
    @Field("paymentid") String? paymentid,
    @Field("duration") String? duration,
  });

  @POST('/api/usr_refundrequested')
  Future<HttpResponse<RefundRequestedApiResponse>> refundRequested({
    @Header("Authorization") String? token,
    @Field("bookingid") String? bookingid,
    @Field("payid") String? payid,
    @Field("amount") String? amount,
    @Field("charges") String? charges,
    @Field("canceltime") String? canceltime,
  });

  @POST('/api/usr_saveorgdetails')
  Future<HttpResponse<SaveOrgDetailsApiResponse>> saveOrgDetails({
    @Header("Authorization") String? token,
    @Field("orgid") String? orgid,
    @Field('email') String? email,
    @Field('empid') String? empid,
    @Field('compid') int? compid,
    @Field('edit') int? edit,
    @Field('id') int? id,
  });

  @POST('/api/usr_deleteorgdetails')
  Future<HttpResponse<DeleteOrgDetailsResponse>> deleteOrgDetails({
    @Header("Authorization") String? token,
    @Field('id') int? id,
  });

  @GET('/api/usr_getbookingdetails')
  Future<HttpResponse<MyBookingDetailApiResponse>> getMyBookingDetail(
      {@Header("Authorization") String? token,
      @Query("bookingid") String? bookingid});

  @GET('/api/usr_getextendbookdetails')
  Future<HttpResponse<ExtendBookDetailsApiResponse>> extendBookings(
      {@Header("Authorization") String? token,
      @Query("bookingid") String? bookingid});
}
