import 'package:jollyapp/data/models/episode.dart';
import 'package:jollyapp/data/services/episode_service.dart';
import 'package:jollyapp/utils/app_exceptions.dart';

class EpisodeRepository {
  final EpisodeService _episodeService = EpisodeService();

  Future<List<Episode>> getEpisodes(
    String podcastId, {
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      return await _episodeService.getEpisodes(
        podcastId,
        page: page,
        perPage: perPage,
      );
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw AppException('Failed to fetch episodes: ${e.toString()}');
    }
  }

  Future<List<Episode>> getNewestEpisodes({int limit = 20}) async {
    try {
      return await _episodeService.getNewestEpisodes(limit: limit);
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw AppException('Failed to fetch newest episodes: ${e.toString()}');
    }
  }
}

