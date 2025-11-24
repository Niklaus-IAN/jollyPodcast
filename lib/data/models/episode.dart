import 'package:jollyapp/data/models/podcast.dart';

class Episode {
  final int id;
  final int podcastId;
  final String title;
  final String contentUrl;
  final String? pictureUrl;
  final String? description;
  final int? duration; // in seconds
  final bool? explicit;
  final int? playCount;
  final int? likeCount;
  final String? publishedAt;
  final Podcast? podcast;

  Episode({
    required this.id,
    required this.podcastId,
    required this.title,
    required this.contentUrl,
    this.pictureUrl,
    this.description,
    this.duration,
    this.explicit,
    this.playCount,
    this.likeCount,
    this.publishedAt,
    this.podcast,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json['id'] ?? 0,
      podcastId: json['podcast_id'] ?? 0,
      title: json['title'] ?? '',
      contentUrl: json['content_url'] ?? '',
      pictureUrl: json['picture_url'],
      description: json['description'],
      duration: json['duration'],
      explicit: json['explicit'],
      playCount: json['play_count'],
      likeCount: json['like_count'],
      publishedAt: json['published_at'],
      podcast: json['podcast'] != null ? Podcast.fromJson(json['podcast']) : null,
    );
  }
}

