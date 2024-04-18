import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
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

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<Dio>(Dio());
  sl.registerSingleton<NewsApiService>(NewsApiService(sl()));
  sl.registerSingleton<ArticleRepository>(ArticleRepositoryImpl(sl()));
  sl.registerSingleton<GetArticleUseCase>(GetArticleUseCase(sl()));
  



  sl.registerFactory<RemoteArticlesBloc>(() => RemoteArticlesBloc(sl()));
  sl.registerSingleton<BookingsService>(BookingsService(sl()));
  sl.registerSingleton<BookingsRepository>(BookingsRepositoryImpl(sl()));
  sl.registerSingleton<GetBookingsUseCase>(GetBookingsUseCase(sl()));



  sl.registerFactory<RemoteBookingsBloc>(() => RemoteBookingsBloc(sl()));

  
}
