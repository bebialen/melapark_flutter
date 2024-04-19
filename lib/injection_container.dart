import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import 'package:winpark/features/booking/data/data_sources/remote/parkingspace_api_service.dart';
//import 'package:winpark/features/daily_news/data/data_sources/remote/news_api_service.dart';

import 'package:winpark/data_sources/news_api_service.dart';
import 'package:winpark/features/booking/data/data_sources/remote/bookings_api_service.dart';
import 'package:winpark/features/booking/data/repository/bookings_repository_impl.dart';
import 'package:winpark/features/booking/domain/repository/bookings_repository.dart';
import 'package:winpark/features/booking/domain/usecases/get_bookings.dart';
import 'package:winpark/features/booking/presentation/bloc/bookings/remote/remote_booking_event.dart';

import 'package:winpark/features/daily_news/data/repository/article_repository_impl.dart';
import 'package:winpark/features/daily_news/domain/repository/article_repository.dart';
import 'package:winpark/features/daily_news/domain/usecases/get_article.dart';
import 'package:winpark/features/daily_news/presentation/bloc/article/remote/remote_article_bloc.dart';
import 'package:winpark/features/notifications/data/data_sources/remote/notification_api_service.dart';
import 'package:winpark/features/notifications/data/repository/notification_repository_impl.dart';
import 'package:winpark/features/notifications/domain/repository/notification_repository.dart';
import 'package:winpark/features/notifications/domain/usecases/get_notification.dart';

import 'data_sources/news_api_service.dart';
import 'features/booking/domain/usecases/request_location_service.dart';
import 'features/booking/presentation/bloc/parkingspace/remote/location_services_bloc.dart';
import 'features/notifications/presentation/bloc/notification/remote_notification_bloc.dart';

import 'features/booking/data/repository/parkingspace_repository_impl.dart';
import 'features/booking/domain/repository/parkingspace_repository.dart';
import 'features/booking/domain/usecases/get_parkingspace.dart';
import 'features/booking/presentation/bloc/parkingspace/remote/remote_parkingspace_bloc.dart';

//final sl = GetIt.instance;
final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  /*
  sl.registerSingleton<Dio>(Dio());
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));
  sl.registerSingleton<ArticleRepository>(ArticleRepositoryImpl(sl()));
  sl.registerSingleton<GetArticleUseCase>(GetArticleUseCase(sl()));
  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));

  sl.registerSingleton<BookingsService>(BookingsService(sl()));
  sl.registerSingleton<BookingsRepository>(BookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetBookingsUseCase>(GetBookingsUseCase(sl()));



  sl.registerFactory<RemoteBookingsBloc>(() => RemoteBookingsBloc(sl()));


  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));
*/
  sl.registerSingleton<Dio>(Dio());
  sl.registerSingleton<ParkingspaceAPIService>(ParkingspaceAPIService(sl()));
  sl.registerSingleton<ParkingspaceRepository>(ParkingspaceImpl(sl()));
  sl.registerSingleton<GetParkingspaceUseCase>(GetParkingspaceUseCase(sl()));
  sl.registerFactory<RemoteParkingspacesBloc>(() => RemoteParkingspacesBloc(sl()));

  sl.registerSingleton<NotificationApiService>(NotificationApiService(sl()));
  sl.registerSingleton<NotificationRepository>(NotificationRepositoryImpl(sl()));
  sl.registerSingleton<GetNotificationUsecase>(GetNotificationUsecase(sl()));
  sl.registerFactory<RemoteNotificationBloc>(() => RemoteNotificationBloc(sl()));

  sl.registerSingleton<BookingsService>(BookingsService(sl()));
  sl.registerSingleton<BookingsRepository>(BookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetBookingsUseCase>(GetBookingsUseCase(sl()));
  sl.registerFactory<RemoteBookingsBloc>(() => RemoteBookingsBloc(sl()));


  sl.registerLazySingleton(() => RequestLocationPermissionUseCase());

  // Register LocationServiceBloc in the service locator, passing RequestLocationPermissionUseCase as a dependency
  sl.registerFactory(() => LocationServiceBloc(sl()));


}
