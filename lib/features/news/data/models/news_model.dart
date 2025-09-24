import 'dart:convert';
import '../../domain/entity/news_entity.dart';


class NewsResponseModel {
  final String status;
  final int totalResults;
  final List<ArticleModel> articles;

  NewsResponseModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsResponseModel.fromJson(Map<String, dynamic> json) {
    return NewsResponseModel(
      status: json['status'] as String,
      totalResults: json['totalResults'] as int,
      articles: (json['articles'] as List<dynamic>?)
          ?.map((e) => ArticleModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'totalResults': totalResults,
    'articles': articles.map((a) => a.toJson()).toList(),
  };

  /// Map to domain entity
  NewsResponseEntity toEntity() => NewsResponseEntity(
    status: status,
    totalResults: totalResults,
    articles: articles.map((m) => m.toEntity()).toList(),
  );

  /// convenience: parse from raw JSON string
  factory NewsResponseModel.fromRawJson(String str) =>
      NewsResponseModel.fromJson(json.decode(str) as Map<String, dynamic>);
}

class ArticleModel {
  final SourceModel source;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? content;

  ArticleModel({
    required this.source,
    required this.title,
    required this.url,
    this.author,
    this.description,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    DateTime? parsedDate;
    final publishedAtRaw = json['publishedAt'] as String?;
    if (publishedAtRaw != null && publishedAtRaw.isNotEmpty) {
      try {
        parsedDate = DateTime.parse(publishedAtRaw);
      } catch (_) {
        parsedDate = null;
      }
    }

    return ArticleModel(
      source: SourceModel.fromJson(json['source'] as Map<String, dynamic>),
      author: json['author'] as String?,
      title: (json['title'] as String?) ?? '',
      description: json['description'] as String?,
      url: (json['url'] as String?) ?? '',
      urlToImage: json['urlToImage'] as String?,
      publishedAt: parsedDate,
      content: json['content'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'source': source.toJson(),
    'author': author,
    'title': title,
    'description': description,
    'url': url,
    'urlToImage': urlToImage,
    'publishedAt': publishedAt?.toUtc().toIso8601String(),
    'content': content,
  };

  ArticleEntity toEntity() => ArticleEntity(
    source: source.toEntity(),
    author: author,
    title: title,
    description: description,
    url: url,
    urlToImage: urlToImage,
    publishedAt: publishedAt,
    content: content,
  );
}

class SourceModel {
  final String? id;
  final String name;

  SourceModel({
    this.id,
    required this.name,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(
      id: json['id'] as String?,
      name: (json['name'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };

  SourceEntity toEntity() => SourceEntity(id: id, name: name);
}
