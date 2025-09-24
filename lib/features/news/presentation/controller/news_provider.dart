import 'package:flutter/foundation.dart';
import '../../domain/entity/news_entity.dart';
import '../../../../core/error/failures.dart';
import '../../domain/use cases/get_top_headlines.dart';

enum NewsStatus { initial, loading, success, error }

class NewsProvider extends ChangeNotifier {
  final GetTopHeadlines getTopHeadlines;

  NewsProvider({required this.getTopHeadlines});

  NewsStatus _status = NewsStatus.initial;
  String? _errorMessage;
  List<ArticleEntity> _articles = const [];

  NewsStatus get status => _status;
  String? get errorMessage => _errorMessage;
  List<ArticleEntity> get articles => _articles;

  Future<void> fetchTopHeadlines({String country = 'us'}) async {
    _status = NewsStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await getTopHeadlines(country: country);
      _articles = response.articles;
      _status = NewsStatus.success;
      notifyListeners();
    } catch (e) {
      _status = NewsStatus.error;
      if (e is Failure) {
        _errorMessage = e.message;
      } else {
        _errorMessage = e.toString();
      }
      notifyListeners();
    }
  }
}


