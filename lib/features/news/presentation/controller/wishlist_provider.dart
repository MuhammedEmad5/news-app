import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entity/news_entity.dart';

class WishlistProvider extends ChangeNotifier {
  static const String boxName = 'wishlist_box';

  final Box _box;

  WishlistProvider(this._box);

  bool isSaved(ArticleEntity article) => _box.containsKey(article.url);

  Future<void> toggle(ArticleEntity article) async {
    if (isSaved(article)) {
      await _box.delete(article.url);
    } else {
      await _box.put(article.url, {
        'title': article.title,
        'url': article.url,
        'urlToImage': article.urlToImage??'',
        'publishedAt': article.publishedAt?.toIso8601String(),
        'author': article.author,
        'sourceName': article.source.name,
        'content': article.content,
        'description': article.description,
      });
    }
    notifyListeners();
  }

  List<ArticleEntity> get items {
    return _box.values.map<ArticleEntity>((dynamic m) {
      final map = Map<String, dynamic>.from(m as Map);
      return ArticleEntity(
        source: SourceEntity(id: null, name: map['sourceName'] as String? ?? ''),
        title: map['title'] as String? ?? '',
        url: map['url'] as String? ?? '',
        urlToImage: map['urlToImage'] as String?,
        publishedAt: (map['publishedAt'] as String?) != null ? DateTime.tryParse(map['publishedAt'] as String) : null,
        author: map['author'] as String?,
        content: map['content'] as String?,
        description: map['description'] as String?,
      );
    }).toList();
  }
}


