import '../entity/news_entity.dart';
import '../repository/news_repository.dart';

class GetTopHeadlines {
  final NewsRepository repository;

  GetTopHeadlines(this.repository);

  Future<NewsResponseEntity> call({String country = 'us'}) {
    return repository.getTopHeadlines(country: country);
  }
}


