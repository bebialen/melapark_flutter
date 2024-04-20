import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:winpark/data_sources/news_api_service.dart';
import 'package:winpark/features/auth/presentation/bloc/auth_block.dart';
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
  sl.registerSingleton<AuthenticationBloc>(AuthenticationBloc());
}
