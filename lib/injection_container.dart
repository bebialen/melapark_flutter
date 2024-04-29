import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:winpark/blocks/prebook_detials/prebook_details_bloc.dart';
import 'package:winpark/blocks/prebook_timing/prebook_timing_bloc.dart';

import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/repository/getProfileDetails_repository.dart';
import 'package:winpark/repository/getcompanydetails_rpository.dart';
import 'package:winpark/repository/getenterprisedetails_repository.dart';
import 'package:winpark/repository/getorgdetails_repository.dart';

import 'package:winpark/repository/implementations/bookings_repository_impl.dart';
import 'package:winpark/repository/bookings_repository.dart';
import 'package:winpark/repository/implementations/getcompanydetails_repository_impl.dart';
import 'package:winpark/repository/implementations/getenterprise_repository_impl.dart';
import 'package:winpark/repository/implementations/getorgdetails_repository_impl.dart';
import 'package:winpark/repository/implementations/getprofiledetails_repository_impl.dart';
import 'package:winpark/repository/implementations/pastbooking_repository_impl.dart';
import 'package:winpark/repository/pastbooking_repository.dart';
import 'package:winpark/usecases/get_bookings.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
//import 'package:winpark/features/daily_news/data/data_sources/remote/news_api_service.dart';
import 'package:winpark/repository/implementations/notification_repository_impl.dart';
import 'package:winpark/repository/notification_repository.dart';
import 'package:winpark/usecases/get_companydetails.dart';
import 'package:winpark/usecases/get_enterprisedetails.dart';
import 'package:winpark/usecases/get_notification.dart';
import 'package:winpark/usecases/get_orgdetails.dart';
import 'package:winpark/usecases/get_pastbookings.dart';
import 'package:winpark/usecases/get_prebook_timing.dart';
import 'package:winpark/usecases/getprofileDetails.dart';
import 'package:winpark/usecases/gte_prebook_details.dart';

import 'blocks/getcompanydetails/remote_getcompanydetails_bloc.dart';
import 'blocks/getenterprisedetails/remote_getenterprisedetails_bloc.dart';
import 'blocks/getorgdetails/remote_getorgdetails_bloc.dart';
import 'blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'blocks/pastbooking/remote_pastbooking_event.dart';
import 'usecases/request_location_service.dart';
import 'blocks/location/location_services_bloc.dart';
import 'blocks/notification/remote_notification_bloc.dart';

import 'repository/implementations/parkingspace_repository_impl.dart';
import 'repository/parkingspace_repository.dart';
import 'usecases/get_parkingspace.dart';
import 'blocks/parkingspace/remote_parkingspace_bloc.dart';

//final sl = GetIt.instance;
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
  sl.registerSingleton<Dio>(Dio());
  sl.registerSingleton<AuthenticationBloc>(AuthenticationBloc());
  sl.registerSingleton<BookingsService>(BookingsService(sl()));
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
  sl.registerFactory(() => LocationServiceBloc(sl()));

  // sl.registerSingleton<GetProfileDetailsApiService>(GetProfileDetailsApiService(sl()));

  sl.registerSingleton<GetProfileDetailsRepository>(
      GetProfileDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetProfileDetailsUsecase>(
      GetProfileDetailsUsecase(sl()));
  sl.registerFactory<RemoteGetProfileDetailsBloc>(
      () => RemoteGetProfileDetailsBloc(sl()));

  sl.registerSingleton<GetOrgDetailsRepository>(
      GetOrgDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetOrgDetailsUseCase>(
      GetOrgDetailsUseCase(sl()));
  sl.registerFactory<RemoteGetOrgDetailsBloc>(
          () => RemoteGetOrgDetailsBloc(sl()));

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

}
