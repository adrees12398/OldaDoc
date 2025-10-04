import 'dart:convert';
class NewsResponse {
  final String? status;
  final int? totalResults;
  final List<Article>? articles;

  NewsResponse({this.status, this.totalResults, this.articles});

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    return NewsResponse(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: json['articles'] != null
          ? (json['articles'] as List).map((i) => Article.fromJson(i)).toList()
          : null,
    );
  }

}

class Article {
  final Source? source;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;
   String? localImagePath;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.localImagePath,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      source: json['source'] != null ? Source.fromJson(json['source']) : null,
      author: json['author'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'],
      content: json['content'],
      localImagePath: json['localImagePath'],
    );
  }


  /// ✅ yahan toMap() likhna hai
  Map<String, dynamic> toMap() {
    return {
      "sourceId": source?.id ?? "",
      "sourceName": source?.name ?? "",
      "author": author ?? "",
      "title": title ?? "",
      "description": description ?? "",
      "url": url ?? "",
      "urlToImage": urlToImage ?? "",
      "publishedAt": publishedAt ?? "",
      "content": content ?? "",
      "localImagePath": localImagePath ?? "",
    };
  }
}

class Source {
  final String? id;
  final String? name;

  Source({this.id, this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      id: json['id'],
      name: json['name'],
    );
  }
}
