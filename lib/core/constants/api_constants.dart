class ApiConstants {
  static const String baseUrl = 'https://newsapi.org/v2';

  /// Pass your NewsAPI.org key at build time:
  /// flutter run --dart-define=NEWS_API_KEY=YOUR_KEY
  static const String apiKey = String.fromEnvironment('NEWS_API_KEY');

  static const String topHeadlines = '/top-headlines';
}
