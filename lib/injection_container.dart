import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:winpark/blocks/getparkingspace/remote_getparkingspace_bloc.dart';

import 'package:winpark/data_sources/bookings_api_service.dart';
import 'package:winpark/repository/changevehicledetails_repository.dart';
import 'package:winpark/repository/getProfileDetails_repository.dart';
import 'package:winpark/repository/getVehicleDetails_repository.dart';

import 'package:winpark/repository/implementations/bookings_repository_impl.dart';
import 'package:winpark/repository/bookings_repository.dart';
import 'package:winpark/repository/implementations/get_vehicledetails_repository_impl.dart';
import 'package:winpark/repository/implementations/getprofiledetails_repository_impl.dart';
import 'package:winpark/repository/implementations/changevehicledetails_repository_impl.dart';
import 'package:winpark/repository/implementations/parkingspaces_repository_impl.dart';
import 'package:winpark/repository/save_vehicleDetails_repository.dart';
import 'package:winpark/usecases/get_bookings.dart';
import 'package:winpark/blocks/bookings/remote_booking_event.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
//import 'package:winpark/features/daily_news/data/data_sources/remote/news_api_service.dart';
import 'package:winpark/repository/implementations/notification_repository_impl.dart';
import 'package:winpark/repository/notification_repository.dart';
import 'package:winpark/usecases/get_notification.dart';
import 'package:winpark/usecases/get_vehicledetails.dart';
import 'package:winpark/usecases/getprofileDetails.dart';
import 'package:winpark/usecases/changevehicledetails.dart';

import 'blocks/getVehicleDetails/remote_getVehicledetails_bloc.dart';
import 'blocks/getprofiledetails/remote_getprofiledetails_bloc.dart';
import 'blocks/savevehicledetails/remote_savevehicledetails_bloc.dart';
import 'usecases/request_location_service.dart';
import 'blocks/location/location_services_bloc.dart';
import 'blocks/notification/remote_notification_bloc.dart';

import 'repository/implementations/parkingspace_repository_impl.dart';
import 'repository/parkingspace_repository.dart';
import 'usecases/get_parkingspace.dart';
// import 'blocks/parkingspace/remote_parkingspace_bloc.dart';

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
  // sl.registerSingleton<ParkingspaceRepository>(ParkingspaceImpl(sl()));
  // sl.registerSingleton<GetParkingspaceUseCase>(GetParkingspaceUseCase(sl()));
  // sl.registerFactory<RemoteParkingspacesBloc>(
  //         () => RemoteParkingspacesBloc(sl()));

  sl.registerSingleton<NotificationRepository>(
      NotificationRepositoryImpl(sl()));
  sl.registerSingleton<GetNotificationUsecase>(GetNotificationUsecase(sl()));
  sl.registerFactory<RemoteNotificationBloc>(
          () => RemoteNotificationBloc(sl()));

  sl.registerSingleton<BookingsRepository>(BookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetBookingsUseCase>(GetBookingsUseCase(sl()));
  sl.registerFactory<RemoteBookingsBloc>(() => RemoteBookingsBloc(sl()));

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

  sl.registerSingleton<GetVehicleDetailsRepository>(
      GetVehicleDetailsRepositoryImpl(sl()));
  sl.registerSingleton<GetVehicleDetailsUsecase>(
      GetVehicleDetailsUsecase(sl()));
  sl.registerFactory<RemoteGetVehicleDetailsBloc>(
          () => RemoteGetVehicleDetailsBloc(sl()));


  sl.registerSingleton<ChangeVehicleDetailsRepository>(
      ChangeVehicleDetailsRepositoryImpl(sl()) as ChangeVehicleDetailsRepository);
  sl.registerSingleton<ChangeVehicleDetailsUsecase>(
      ChangeVehicleDetailsUsecase(sl()));
  sl.registerFactory<RemoteChangeVehicleDetailsBloc>(
          () => RemoteChangeVehicleDetailsBloc(sl()));



  //get parkingSpaces

  sl.registerSingleton<GetParkingSpacesRepository>(
      GetParkingSpacesRepositoryImpl(sl()) as GetParkingSpacesRepository);
  sl.registerSingleton<GetParkingSpacesUseCase>(
      GetParkingSpacesUseCase(sl()));
  sl.registerFactory<RemoteGetParkingSpacesBloc>(
          () => RemoteGetParkingSpacesBloc(sl()));
}
