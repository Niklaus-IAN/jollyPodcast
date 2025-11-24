import 'package:jollyapp/data/models/episode.dart';
import 'package:jollyapp/data/services/api_service.dart';
import 'package:jollyapp/data/services/podcast_service.dart';
import 'package:jollyapp/utils/constants.dart';

class EpisodeService {
  final ApiService _apiService = ApiService();
  final PodcastService _podcastService = PodcastService();

  Future<List<Episode>> getEpisodes(
    String podcastId, {
    int page = 1,
    int perPage = 10,
  }) async {
    final response = await _apiService.get(
      '${ApiConstants.episodesEndpoint}/$podcastId/episodes',
      queryParameters: {
        'page': page,
        'per_page': perPage,
      },
    );

    // Handle nested structure: data.data.data
    if (response.data is Map) {
      final data = response.data['data'];
      if (data is Map && data['data'] is Map) {
        final innerData = data['data'];
        if (innerData['data'] is List) {
          final List<dynamic> episodesList = innerData['data'];
          return episodesList.map((json) => Episode.fromJson(json)).toList();
        }
      }
      // Fallback: try data.data if triple nesting doesn't exist
      if (data is Map && data['data'] is List) {
        final List<dynamic> episodesList = data['data'];
        return episodesList.map((json) => Episode.fromJson(json)).toList();
      }
    }

    return [];
  }

  Future<List<Episode>> getNewestEpisodes({
    int limit = 20,
  }) async {
    try {
      // Fetch top podcasts
      final podcasts = await _podcastService.getTopPodcasts(perPage: 10);
      
      // Fetch episodes from each podcast
      List<Episode> allEpisodes = [];
      for (var podcast in podcasts) {
        try {
          final episodes = await getEpisodes(
            podcast.id.toString(),
            page: 1,
            perPage: 5, // Get first 5 episodes from each podcast
          );
          allEpisodes.addAll(episodes);
        } catch (e) {
          // Continue if one podcast fails
          continue;
        }
      }

      // Sort by published_at (newest first)
      allEpisodes.sort((a, b) {
        if (a.publishedAt == null && b.publishedAt == null) return 0;
        if (a.publishedAt == null) return 1;
        if (b.publishedAt == null) return -1;
        return b.publishedAt!.compareTo(a.publishedAt!);
      });

      // Limit results
      return allEpisodes.take(limit).toList();
    } catch (e) {
      return [];
    }
  }
}

