class Podcast {
  final int id;
  final String title;
  final String? author;
  final String? pictureUrl;
  final String? description;
  final String? categoryName;
  final String? categoryType;
  final int? subscriberCount;

  Podcast({
    required this.id,
    required this.title,
    this.author,
    this.pictureUrl,
    this.description,
    this.categoryName,
    this.categoryType,
    this.subscriberCount,
  });

  factory Podcast.fromJson(Map<String, dynamic> json) {
    return Podcast(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      author: json['author'],
      pictureUrl: json['picture_url'],
      description: json['description'],
      categoryName: json['category_name'],
      categoryType: json['category_type'],
      subscriberCount: json['subscriber_count'],
    );
  }
}

