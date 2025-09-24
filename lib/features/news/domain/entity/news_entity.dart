class NewsResponseEntity {
  final String status;
  final int totalResults;
  final List<ArticleEntity> articles;

  NewsResponseEntity({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
}

class ArticleEntity {
  final SourceEntity source;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? content;

  ArticleEntity({
    required this.source,
    required this.title,
    required this.url,
    this.author,
    this.description,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });
}

class SourceEntity {
  final String? id;
  final String name;

  SourceEntity({this.id, required this.name});
}
