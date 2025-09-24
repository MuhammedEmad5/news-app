import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/news_model.dart';

abstract class NewsRemoteDataSource {
  Future<NewsResponseModel> getTopHeadlines({String country});
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final DioClient dioClient;

  NewsRemoteDataSourceImpl(this.dioClient);

  @override
  Future<NewsResponseModel> getTopHeadlines({String country = 'us'}) async {
    try {
      final response = await dioClient.dio.get(
        ApiConstants.topHeadlines,
        queryParameters: {
          'country': country,
          'apiKey': ApiConstants.apiKey,
        },
      );

      if (response.statusCode == 200) {
        return NewsResponseModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException('Failed to fetch news');
      }
    } on DioException catch (e) {
      String message = e.message ?? 'Unknown Dio error';
      if (e.response?.data is Map<String, dynamic>) {
        final map = e.response!.data as Map<String, dynamic>;
        if (map['message'] is String) message = map['message'] as String;
      }
      throw ServerException(message);
    }
  }
}
