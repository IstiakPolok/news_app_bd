class Article {
  final Source source;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final String publishedAt;
  final String? content;

  Article({
    required this.source,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,
    required this.publishedAt,
    this.content,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      source: Source(name: json['source'] ?? 'Unknown'),
      author: null,
      title: json['title'] ?? 'No Title',
      description: json['snippet'],
      url: json['link'] ?? '',
      urlToImage: json['imageUrl'],
      publishedAt: json['date'] ?? '',
      content: null,
    );
  }
}

class Source {
  final String? id;
  final String name;

  Source({this.id, required this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(id: null, name: json['name'] ?? 'Unknown');
  }
}
