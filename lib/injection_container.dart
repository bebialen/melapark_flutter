import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:parkochi/blocks/getparkingspaceDetails/remote_getparkinglist_map_bloc.dart';
import 'package:parkochi/blocks/payment/booking_cancel/payment_cancel_bloc.dart';
import 'package:parkochi/blocks/payment/booking_confirm/payment_confirm_bloc.dart';
import 'package:parkochi/blocks/payment/booking_started/payment_started_bloc.dart';
import 'package:parkochi/blocks/refundRequested/refundRequested_bloc.dart';
import 'package:parkochi/blocks/sendOtp_bloc/sendOtp_bloc.dart';
import 'package:parkochi/blocks/updatePhoneNumber_bloc/updatePhoneNumber_bloc.dart';
import 'package:parkochi/blocks/verify_otp/verify_otp_block.dart';
import 'package:parkochi/data_sources/auth_data_source/auth_api_service.dart';

import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/features/auth/domain/repository/auth_repository.dart';
import 'package:parkochi/features/auth/domain/repository/auth_repository_impl.dart';
import 'package:parkochi/features/auth/domain/usecases/auth_usecase.dart';
import 'package:parkochi/features/auth/presentation/bloc/google_register_bloc.dart';
import 'package:parkochi/features/auth/presentation/bloc/register_bloc.dart';
import 'package:parkochi/repository/Booking_payment_repository.dart';
import 'package:parkochi/repository/UpdatePhoneNumber_repository.dart';
import 'package:parkochi/repository/booking_extend_repository.dart';
import 'package:parkochi/repository/booking_payment_extend_repository.dart';
import 'package:parkochi/repository/deleteVehicleDetails_repository.dart';
import 'package:parkochi/repository/deleteorgdetails_repository.dart';
import 'package:parkochi/repository/editProfileDetails_repository.dart';
import 'package:parkochi/repository/implementations/booking_extend_repository_impl.dart';
import 'package:parkochi/repository/implementations/booking_payment_extend_repository_impl.dart';
import 'package:parkochi/repository/implementations/booking_payment_repository_impl.dart';

import 'package:parkochi/repository/implementations/bookings_repository_impl.dart';
import 'package:parkochi/repository/bookings_repository.dart';
import 'package:parkochi/repository/implementations/deleteVehicleDetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/deleteorgdetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/editProfileDetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/pastbooking_repository_impl.dart';
import 'package:parkochi/repository/implementations/refundRequested_repository_impl.dart';
import 'package:parkochi/repository/implementations/saveorgdetails_repository_impl.dart';

import 'package:parkochi/repository/implementations/savevehicledetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/sendOtp_repository_impl.dart';
import 'package:parkochi/repository/implementations/updatePhoneNumber_repository_impl.dart';
import 'package:parkochi/repository/pastbooking_repository.dart';
import 'package:parkochi/repository/refundRequested_repository.dart';
import 'package:parkochi/repository/save_vehicleDetails_repository.dart';
import 'package:parkochi/repository/implementations/mybookingdetail_repository_impl.dart';
import 'package:parkochi/repository/mybookingdetail_repository.dart';
import 'package:parkochi/repository/saveorgdetails_repository.dart';
import 'package:parkochi/repository/sendOtp_repository.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routeDetails/routeDetails.bloc.dart';
import 'package:parkochi/screens/ValueAddedServices/Bloc/routes/routes.bloc.dart';
import 'package:parkochi/screens/ValueAddedServices/repository/valueAddedService.Repository.dart';
import 'package:parkochi/screens/ValueAddedServices/repository/valueAddedService.RepositoryImpl.dart';
import 'package:parkochi/screens/ValueAddedServices/usecases/valueAddedService.usecase.dart';
import 'package:parkochi/screens/ValueAddedServices/valueaddedService.apiService.dart';
import 'package:parkochi/usecases/bookingpayment_extend_usecase.dart';

import 'package:parkochi/usecases/bookingpayment_usecase.dart';
import 'package:parkochi/usecases/deleteorgdetails.dart';
import 'package:parkochi/usecases/deletevehicledetails.dart';
import 'package:parkochi/usecases/editProfileDetails_usecase.dart';
import 'package:parkochi/usecases/get_bookingextenddetails_usecase.dart';
import 'package:parkochi/usecases/get_bookings.dart';
import 'package:parkochi/blocks/bookings/remote_booking_event.dart';
import 'package:parkochi/features/auth/presentation/bloc/auth_block.dart';

import 'package:parkochi/features/auth/domain/repository/auth_repository.dart';
import 'package:parkochi/features/auth/domain/repository/auth_repository_impl.dart';
import 'package:parkochi/features/auth/domain/usecases/auth_usecase.dart';
//import 'package:parkochi/features/daily_news/data/data_sources/remote/news_api_service.dart';

import 'package:parkochi/repository/implementations/notification_repository_impl.dart';
import 'package:parkochi/repository/notification_repository.dart';
import 'package:parkochi/usecases/get_mybookingdetail.dart';
import 'package:parkochi/usecases/get_notification.dart';

import 'package:parkochi/blocks/prebook_detials/prebook_details_bloc.dart';
import 'package:parkochi/blocks/prebook_timing/prebook_timing_bloc.dart';

import 'package:parkochi/data_sources/bookings_api_service.dart';
import 'package:parkochi/repository/changevehicledetails_repository.dart';
import 'package:parkochi/repository/getProfileDetails_repository.dart';
import 'package:parkochi/repository/getcompanydetails_repository.dart';
import 'package:parkochi/repository/getenterprisedetails_repository.dart';
import 'package:parkochi/repository/getorgdetails_repository.dart';

import 'package:parkochi/repository/implementations/bookings_repository_impl.dart';
import 'package:parkochi/repository/bookings_repository.dart';
import 'package:parkochi/repository/implementations/getcompanydetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/getenterprise_repository_impl.dart';
import 'package:parkochi/repository/implementations/getorgdetails_repository_impl.dart';
import 'package:parkochi/repository/getVehicleDetails_repository.dart';

import 'package:parkochi/repository/implementations/get_vehicledetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/getprofiledetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/changevehicledetails_repository_impl.dart';
import 'package:parkochi/repository/implementations/parkingslist_repository_impl.dart';
import 'package:parkochi/repository/implementations/parkingspace_repository_impl.dart';
import 'package:parkochi/repository/parkingslist_repository.dart';
import 'package:parkochi/usecases/get_companydetails.dart';
import 'package:parkochi/usecases/get_enterprisedetails.dart';
import 'package:parkochi/usecases/get_orgdetails.dart';
import 'package:parkochi/usecases/get_parkingspace.dart';
import 'package:parkochi/usecases/get_vehicledetails.dart';
import 'package:parkochi/usecases/getprofileDetails.dart';
import 'package:parkochi/usecases/changevehicledetails.dart';
import 'package:parkochi/usecases/refundRequested_usecase.dart';
import 'package:parkochi/usecases/saveorgdetails.dart';
import 'package:parkochi/usecases/savevehicledetails.dart';
import 'package:parkochi/usecases/sendOtp_usecase.dart';
import 'package:parkochi/usecases/updatePhoneNumber_usecase.dart';
import 'blocks/changevehicledetails/remote_changevehicledetails_bloc.dart';
import 'blocks/deleteorgdetails/remote_deleteorgdetails_bloc.dart';
import 'blocks/getBookingExtendDetail/booking_extend_details_bloc.dart';
import 'blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import 'blocks/getmybookingdetail/mybookingdetail_bloc.dart';
import 'blocks/getparkingspaceDetails/remote_getparkinglist_bloc.dart';
import 'package:parkochi/usecases/get_pastbookings.dart';
import 'package:parkochi/usecases/get_prebook_timing.dart';
import 'package:parkochi/usecases/getprofileDetails.dart';
import 'package:parkochi/usecases/gte_prebook_details.dart';

import 'blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import 'blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'blocks/parkingspace/remote_parkingspace_bloc.dart';
import 'blocks/pastbooking/remote_pastbooking_event.dart';
import 'blocks/payment/extend_cancel/paymentextend_cancel_bloc.dart';
import 'blocks/payment/extend_confirm/paymentextend_confirm_bloc.dart';
import 'blocks/payment/extend_started/paymentextend_started_bloc.dart';
import 'blocks/saveorgdetails/remote_saveorgdetails_bloc.dart';
import 'blocks/savevehicledetails_bloc/remote_savevehicledetails_bloc.dart';
import 'blocks/vehicle_details_delete/vehicledetailsdelete_bloc.dart';
import 'core/crypto_helper.dart';
import 'usecases/request_location_service.dart';
import 'blocks/location/location_services_bloc.dart';
import 'blocks/notification/remote_notification_bloc.dart';
import 'repository/parkingspace_repository.dart';
import 'usecases/getParkingsList.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  /*
  sl.registerSingleton<Dio>(Dio());
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));
  sl.registerSingleton<ArticleRepository>(ArticleRepositoryImpl(sl()));
  sl.registerSingleton<GetArticleUseCase>(GetArticleUseCase(sl()));
  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));
  sl.registerSingleton<AuthenticationBloc>(AuthenticationBloc());

  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));

  sl.registerSingleton<BookingsService>(BookingsService(sl()));
  sl.registerSingleton<BookingsRepository>(BookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetBookingsUseCase>(GetBookingsUseCase(sl()));



  sl.registerFactory<RemoteBookingsBloc>(() => RemoteBookingsBloc(sl()));


  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));
*/
  Dio dio = new Dio();
  sl.registerSingleton<AuthenticationService>(AuthenticationService(dio));

  sl.registerSingleton<AuthenticationRepository>(
      AuthenticationRepositoryImpl(sl()));
  sl.registerSingleton<AuthenticationUseCase>(AuthenticationUseCase(sl()));
  AuthenticationBloc authBloc = AuthenticationBloc(sl());

// ///Encryption using Interceptor
//   sl.registerLazySingleton<CryptoHelper>(
//         () => CryptoHelper(
//       "Z6AX462T0XKHD7TG", // Replace with actual base64 key
//       "5705948199410001",  // Replace with actual base64 IV
//     ),
//   );
//
//   dio.interceptors.add(
//     InterceptorsWrapper(
//       onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
//         final cryptoHelper = sl<CryptoHelper>(); // ✅ Get CryptoHelper from GetIt
//
//         try {
//           if (options.queryParameters.isNotEmpty) {
//             // Convert the entire queryParameters map to a JSON string
//             String jsonString = jsonEncode(options.queryParameters);
//             print("the jsonString is ${jsonString}");
//
//             // Encrypt the entire JSON string
//             String encryptedData = cryptoHelper.encrypt(jsonString);
//
//             // Replace the query parameters with the single encrypted 'data' field
//             options.queryParameters = {"data": encryptedData};
//             // Map<String, String> encryptedParams = {};
//             // print("encryptedParams without encryption${encryptedParams}");
//             //
//             // // Encrypt each query parameter individually
//             // options.queryParameters.forEach((key, value) {
//             //   encryptedParams[key] = cryptoHelper.encrypt(value.toString());
//             // });
//             // print("encryptedParams ${encryptedParams}");
//
//             // Wrap everything inside a "data" key
//             // options.queryParameters = {"data": jsonEncode(encryptedParams)};
//           }
//           if (options.data is Map<String, dynamic>) {
//             // Convert request payload to JSON string
//             final jsonPayload = jsonEncode(options.data);
//
//             print("the json payload looks like this ${jsonPayload}");
//
//             // Encrypt JSON string
//             final encryptedData = cryptoHelper.encrypt(jsonPayload);
//
//             // Replace original payload with encrypted "data" field
//             options.data = {"data": encryptedData};
//
//             print("🔒 Encrypted Request: ${options.data}");
//           }
//         } catch (e) {
//           print("Error encrypting request: $e");
//         }
//
//         return handler.next(options); // Continue sending request
//       },
//
//       onResponse: (Response response, ResponseInterceptorHandler handler) {
//         final cryptoHelper = sl<CryptoHelper>(); // ✅ Get CryptoHelper from GetIt
//
//         try {
//           if (response.data is Map && response.data.containsKey("data")) {
//             // Extract encrypted data
//             final encryptedData = response.data["data"] as String;
//
//             // Decrypt the data
//             final decryptedData = cryptoHelper.decrypt(encryptedData);
//             print("🔓 Decrypted Response: $decryptedData");
//
//             // Convert decrypted string to JSON
//             final Map<String, dynamic> jsonResponse = jsonDecode(decryptedData);
//
//             // Replace the original response data with the decrypted JSON
//             response.data = jsonResponse;
//
//             // Check for _logcode and trigger LogoutEvent if necessary
//             if (jsonResponse['Response'] is List && jsonResponse['Response'].isNotEmpty) {
//               var firstElement = jsonResponse['Response'][0];
//               if (firstElement is List &&
//                   firstElement.isNotEmpty &&
//                   firstElement[0]['_logcode'] != null) {
//                 int logcode = firstElement[0]['_logcode'];
//                 if (logcode.toString().endsWith('1') && logcode != 1001) {
//                   authBloc.add(LogoutEvent());
//                 }
//               }
//             }
//           }
//         } catch (e) {
//           print("Error decrypting response: $e");
//         }
//
//         return handler.next(response); // Continue processing response
//       },
//
//       onError: (DioException e, ErrorInterceptorHandler handler) {
//         if (e.response?.statusCode == 401) {
//           authBloc.add(LogoutEvent()); // Handle unauthorized response
//         }
//         return handler.next(e);
//       },
//     ),
//   );

  dio.interceptors.add(
    InterceptorsWrapper(

      onResponse: (Response response, ResponseInterceptorHandler handler) {
        if (response.data is String) {
          var responseBody = jsonDecode(response.data);
          if (responseBody['Response'] is List &&
              responseBody['Response'].isNotEmpty) {
            var firstElement = responseBody['Response'][0];
            if (firstElement is List &&
                firstElement.isNotEmpty &&
                firstElement[0]['_logcode'] != null) {
              int logcode = firstElement[0]['_logcode'];
              if (logcode.toString().endsWith('1') && logcode != 1001) {
                authBloc.add(LogoutEvent());
              }
            }
          }
        } else if (response.data is Map) {
          var responseBody = response.data;
          if (responseBody['Response'] is List &&
              responseBody['Response'].isNotEmpty) {
            var firstElement = responseBody['Response'][0];
            if (firstElement is List &&
                firstElement.isNotEmpty &&
                firstElement[0]['_logcode'] != null) {
              int logcode = firstElement[0]['_logcode'];
              if (logcode.toString().endsWith('1') && logcode != 1001) {
                authBloc.add(LogoutEvent());

              }
            }
          }
        }
        return handler.next(response); // continue
      },
      onError: (DioException e, ErrorInterceptorHandler handler) {
        if (e.response?.statusCode == 401) {
          // Handle unauthorized response here
          authBloc.add(LogoutEvent());

          // print("this is a event");
        }
        return handler.next(e); // continue
      },
    ),
  );

  sl.registerSingleton<Dio>(dio);

  sl.registerSingleton<AuthenticationBloc>(authBloc);
  sl.registerSingleton<VerifyOtpBloc>(VerifyOtpBloc(sl()));
  sl.registerSingleton<RegistrationBloc>(RegistrationBloc(sl()));
  sl.registerSingleton<GoogleRegistrationBloc>(GoogleRegistrationBloc(sl()));
  sl.registerSingleton<BookingsService>(BookingsService(sl()));



  ///Save Profile details
  ///TODO:Refactor entire module with BLOC architecture principles

  // // Register Repository Implementation
  // sl.registerLazySingleton<EditProfileDetailsRepository>(
  //       () => EditProfileDetailsRepositoryImpl(sl<BookingsService>()),
  // );
  //
  // // Register Use Case
  // sl.registerLazySingleton<EditProfileDetailsUsecase>(
  //       () => EditProfileDetailsUsecase(sl<EditProfileDetailsRepository>()),
  // );

  //main screen
  sl.registerSingleton<ParkingspaceRepository>(ParkingspaceImpl(sl()));
  sl.registerSingleton<GetParkingspaceUseCase>(GetParkingspaceUseCase(sl()));
  sl.registerFactory<RemoteParkingspacesBloc>(
      () => RemoteParkingspacesBloc(sl()));

  sl.registerSingleton<NotificationRepository>(
      NotificationRepositoryImpl(sl()));
  sl.registerSingleton<GetNotificationUsecase>(GetNotificationUsecase(sl()));
  sl.registerFactory<RemoteNotificationBloc>(
      () => RemoteNotificationBloc(sl()));

  sl.registerSingleton<BookingsRepository>(BookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetBookingsUseCase>(GetBookingsUseCase(sl()));
  sl.registerFactory<RemoteBookingsBloc>(() => RemoteBookingsBloc(sl()));

  sl.registerSingleton<PastBookingsRepository>(
      PastBookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetPastBookingsUseCase>(GetPastBookingsUseCase(sl()));
  sl.registerFactory<RemotePastBookingsBloc>(
      () => RemotePastBookingsBloc(sl()));

  sl.registerSingleton<GetPrebookDetailsUseCase>(
      GetPrebookDetailsUseCase(sl()));
  sl.registerFactory<PrebookDetailsBloc>(() => PrebookDetailsBloc(sl()));

  sl.registerSingleton<GetPrebookTimingUseCase>(GetPrebookTimingUseCase(sl()));
  sl.registerFactory<PrebookTimingBloc>(() => PrebookTimingBloc(sl()));

  sl.registerLazySingleton(() => RequestLocationPermissionUseCase());

  // Register LocationServiceBloc in the service locator, passing RequestLocationPermissionUseCase as a dependency
  sl.registerFactory(() => LocationServiceBloc());

  // sl.registerSingleton<GetProfileDetailsApiService>(GetProfileDetailsApiService(sl()));
  // sl.registerSingleton<GetProfileDetailsRepository>(
  //     GetProfileDetailsRepositoryImpl(sl()));
  // sl.registerSingleton<GetProfileDetailsUsecase>(
  //     GetProfileDetailsUsecase(sl()));
  // sl.registerFactory<RemoteGetProfileDetailsBloc>(
  //     () => RemoteGetProfileDetailsBloc(sl()));

  //Profile details
  sl.registerSingleton<GetProfileDetailsRepository>(
      GetProfileDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetProfileDetailsUsecase>(
      GetProfileDetailsUsecase(sl()));
  sl.registerFactory<RemoteGetProfileDetailsBloc>(
      () => RemoteGetProfileDetailsBloc(sl()));
//Update Phone Number
  sl.registerSingleton<SendOtpRepository>(SendOtpRepositoryImpl(sl()));
  sl.registerSingleton<SendOtpUsecase>(SendOtpUsecase(sl()));
  sl.registerFactory<RemoteSendOtpBloc>(() => RemoteSendOtpBloc(sl()));

  sl.registerSingleton<UpdatePhoneNumberRepository>(
      UpdatePhoneNumberRepositoryImpl(sl()));
  sl.registerSingleton<UpdatePhoneNumberUsecase>(
      UpdatePhoneNumberUsecase(sl()));
  sl.registerFactory<RemoteUpdatePhoneNumberBloc>(
      () => RemoteUpdatePhoneNumberBloc(sl()));

  sl.registerSingleton<GetOrgDetailsRepository>(
      GetOrgDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetOrgDetailsUseCase>(GetOrgDetailsUseCase(sl()));
  sl.registerFactory<RemoteGetOrgDetailsBloc>(
      () => RemoteGetOrgDetailsBloc(sl()));

  sl.registerSingleton<SaveOrgDetailsRepository>(
      SaveOrgDetailsRepositoryImpl(sl()));
  sl.registerSingleton<SaveOrgDetailsUsecase>(SaveOrgDetailsUsecase(sl()));
  sl.registerFactory<RemoteSaveOrgDetailsBloc>(
      () => RemoteSaveOrgDetailsBloc(sl()));

  sl.registerSingleton<DeleteOrgDetailsRepository>(
      DeleteOrgDetailsRepositoryImpl(sl()));
  sl.registerSingleton<DeleteOrgDetailsUsecase>(DeleteOrgDetailsUsecase(sl()));
  sl.registerFactory<RemoteDeleteOrgDetailsBloc>(
      () => RemoteDeleteOrgDetailsBloc(sl()));

  sl.registerSingleton<GetEnterpriseDetailsRepository>(
      GetEnterpriseRepositoryImpl(sl()));
  sl.registerSingleton<GetEnterpriseDetailsUseCase>(
      GetEnterpriseDetailsUseCase(sl()));
  sl.registerFactory<RemoteGetEnterpriseDetailsBloc>(
      () => RemoteGetEnterpriseDetailsBloc(sl()));

  sl.registerSingleton<GetCompanyDetailsRepository>(
      GetCompanyDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetCompanyDetailsUseCase>(
      GetCompanyDetailsUseCase(sl()));
  sl.registerFactory<RemoteGetCompanyDetailsBloc>(
      () => RemoteGetCompanyDetailsBloc(sl()));

  sl.registerSingleton<GetVehicleDetailsRepository>(
      GetVehicleDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetVehicleDetailsUsecase>(
      GetVehicleDetailsUsecase(sl()));
  sl.registerFactory<RemoteGetVehicleDetailsBloc>(
      () => RemoteGetVehicleDetailsBloc(sl()));

  // sl.registerSingleton<ChangeVehicleDetailsRepository>(
  //     ChangeVehicleDetailsRepositoryImpl(sl())
  //         as ChangeVehicleDetailsRepository);
  // sl.registerSingleton<ChangeVehicleDetailsUsecase>(
  //     ChangeVehicleDetailsUsecase(sl()));
  // sl.registerFactory<RemoteChangeVehicleDetailsBloc>(
  //     () => RemoteChangeVehicleDetailsBloc(sl()));
  //get parkingSpaces

  sl.registerSingleton<GetParkingsListRepository>(
      GetParkingsListRepositoryImpl(sl()) as GetParkingsListRepository);
  sl.registerSingleton<GetParkingsListUseCase>(GetParkingsListUseCase(sl()));
  sl.registerFactory<RemoteGetParkingsListBloc>(
      () => RemoteGetParkingsListBloc(sl()));
  sl.registerFactory<RemoteGetParkingsListMapBloc>(
      () => RemoteGetParkingsListMapBloc(sl()));


  //VAS


  // Services
  sl.registerLazySingleton<VASService>(() => VASService(sl<Dio>()));

  // Repositories
  sl.registerLazySingleton<ValueAddedServiceRepository>(
          () => ValueAddedServiceRepositoryImpl(sl<VASService>()));

  // UseCases
  sl.registerLazySingleton(() => ValueAddedServiceUseCase(sl<ValueAddedServiceRepository>()));

  // Blocs
  sl.registerFactory(() => RoutesBloc(sl<ValueAddedServiceUseCase>()));
  sl.registerFactory(() => RouteDetailsBloc(sl<ValueAddedServiceUseCase>()));

  //save vehicle details




  sl.registerSingleton<SaveVehicleDetailsRepository>(
      SaveVehicleDetailsRepositoryImpl(sl()) as SaveVehicleDetailsRepository);
  sl.registerSingleton<SaveVehicleDetailsUsecase>(
      SaveVehicleDetailsUsecase(sl()));
  sl.registerFactory<RemoteSaveVehicleDetailsBloc>(
      () => RemoteSaveVehicleDetailsBloc(sl()));

  //delete vehicle details
  sl.registerSingleton<DeleteVehicleDetailsRepository>(
      DeleteVehicleDetailsRepositoryImpl(sl())
          as DeleteVehicleDetailsRepository);
  sl.registerSingleton<DeleteVehicleDetailsUsecase>(
      DeleteVehicleDetailsUsecase(sl()));
  sl.registerFactory<RemoteDeleteVehicleDetailsBloc>(
      () => RemoteDeleteVehicleDetailsBloc(sl()));

  sl.registerSingleton<BookingPaymentRepository>(
      BookingPaymentRepositoryImplementation(sl()) as BookingPaymentRepository);
  sl.registerSingleton<BookingPaymentUseCase>(BookingPaymentUseCase(sl()));
  sl.registerFactory<BookingStartedBloc>(() => BookingStartedBloc(sl()));
  sl.registerFactory<BookingConfirmBloc>(() => BookingConfirmBloc(sl()));
  sl.registerFactory<BookingCancelBloc>(() => BookingCancelBloc(sl()));

  sl.registerSingleton<RefundRequestedRepository>(
      RefundRequestedRepositoryImpl(sl()) as RefundRequestedRepository);
  sl.registerSingleton<RefundRequestedUseCase>(RefundRequestedUseCase(sl()));
  sl.registerFactory<RefundRequestedBloc>(() => RefundRequestedBloc(sl()));

  sl.registerSingleton<MyBookingDetailRepository>(
      MyBookingDetailRepositoryImpl(sl()));
  sl.registerSingleton<GetMyBookingDetailUseCase>(
      GetMyBookingDetailUseCase(sl()));
  sl.registerFactory<MyBookingDetailBloc>(() => MyBookingDetailBloc(sl()));

  sl.registerSingleton<BookingExtendRepository>(
      BookingExtendRepositoryImpl(sl()));
  sl.registerSingleton<GetExtendbookDetailsUseCase>(
      GetExtendbookDetailsUseCase(sl()));
  sl.registerFactory<ExtendbookDetailsBloc>(() => ExtendbookDetailsBloc(sl()));

  sl.registerSingleton<BookingPaymentExtendRepository>(
      BookingPaymentExtendRepositoryImplementation(sl())
          as BookingPaymentExtendRepository);
  sl.registerSingleton<BookingPaymentExtendUseCase>(
      BookingPaymentExtendUseCase(sl()));
  sl.registerFactory<BookingExtendStartedBloc>(
      () => BookingExtendStartedBloc(sl()));
  sl.registerFactory<BookingExtendConfirmBloc>(
      () => BookingExtendConfirmBloc(sl()));
  sl.registerFactory<BookingExtendCancelBloc>(
      () => BookingExtendCancelBloc(sl()));
}
