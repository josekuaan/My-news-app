/// Wraps the list of [News] articles returned by the Finnhub API.
class NewsResponse {
  final List<News> news;

  NewsResponse._({required this.news});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse._(
      news: (json['news'] as List<dynamic>)
          .map((item) => News.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Represents a single news article.
class News {
  final int? id;
  final String? category;
  final String? source;
  final String? headline;
  final String? summary;
  final int? time;
  final String? url;
  final String? image;

  const News({
    this.id,
    this.category,
    this.source,
    this.headline,
    this.summary,
    this.time,
    this.url,
    this.image,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'] as int?,
      category: json['category'] as String?,
      source: json['source'] as String?,
      headline: json['headline'] as String?,
      summary: json['summary'] as String?,
      time: json['datetime'] as int?,
      url: json['url'] as String?,
      image: json['image'] as String?,
    );
  }
}
