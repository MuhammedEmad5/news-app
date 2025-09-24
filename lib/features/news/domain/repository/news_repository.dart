import '../entity/news_entity.dart';

abstract class NewsRepository {
  Future<NewsResponseEntity> getTopHeadlines({String country = 'us'});
}


