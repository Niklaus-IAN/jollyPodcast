import 'package:jollyapp/data/models/podcast.dart';
import 'package:jollyapp/data/services/api_service.dart';
import 'package:jollyapp/utils/constants.dart';

class PodcastService {
  final ApiService _apiService = ApiService();

  Future<List<Podcast>> getTopPodcasts({
    int page = 1,
    int perPage = 20,
  }) async {
    final response = await _apiService.get(
      ApiConstants.podcastsEndpoint,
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
          final List<dynamic> podcastsList = innerData['data'];
          return podcastsList.map((json) => Podcast.fromJson(json)).toList();
        }
      }
      // Fallback: try data.data if triple nesting doesn't exist
      if (data is Map && data['data'] is List) {
        final List<dynamic> podcastsList = data['data'];
        return podcastsList.map((json) => Podcast.fromJson(json)).toList();
      }
    }

    return [];
  }
}

