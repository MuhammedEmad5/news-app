import 'package:dio/dio.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entity/news_entity.dart';
import '../../domain/repository/news_repository.dart';
import '../data source/news_remote_data_source.dart';
import '../models/news_model.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  NewsRepositoryImpl({required this.remoteDataSource, required this.networkInfo});

  @override
  Future<NewsResponseEntity> getTopHeadlines({String country = 'us'}) async {
    if (!await networkInfo.isConnected) {
      throw const ServerFailure('No internet connection');
    }
    try {
      // After refactor, remote returns NewsResponseModel
      final NewsResponseModel response = await remoteDataSource.getTopHeadlines(country: country);
      return response.toEntity();
    } on ServerException catch (e) {
      // Map server messages to Failure for UI
      throw ServerFailure(e.message);
    } on DioException catch (e) {
      // Network-specific errors
      if (e.type == DioExceptionType.connectionTimeout || e.type == DioExceptionType.sendTimeout || e.type == DioExceptionType.receiveTimeout) {
        throw const ServerFailure('Connection timed out. Please try again.');
      }
      if (e.type == DioExceptionType.connectionError) {
        throw const ServerFailure('Could not connect to server.');
      }
      throw ServerFailure(e.message ?? 'Network error');
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}


