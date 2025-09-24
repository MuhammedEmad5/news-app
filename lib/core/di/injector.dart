import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../../features/news/data/data source/news_remote_data_source.dart';
import '../../features/news/data/repository/news_repository_impl.dart';
import '../../features/news/domain/repository/news_repository.dart';
import '../../features/news/domain/use cases/get_top_headlines.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {

  sl.registerLazySingleton(() => DioClient());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  sl.registerLazySingleton<NewsRemoteDataSource>(() => NewsRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<NewsRepository>(() => NewsRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ));

  sl.registerLazySingleton(() => GetTopHeadlines(sl()));
}


