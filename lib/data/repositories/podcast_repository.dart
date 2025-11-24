import 'package:jollyapp/data/models/podcast.dart';
import 'package:jollyapp/data/services/podcast_service.dart';
import 'package:jollyapp/utils/app_exceptions.dart';

class PodcastRepository {
  final PodcastService _podcastService = PodcastService();

  Future<List<Podcast>> getTopPodcasts({int page = 1, int perPage = 20}) async {
    try {
      return await _podcastService.getTopPodcasts(page: page, perPage: perPage);
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw AppException('Failed to fetch podcasts: ${e.toString()}');
    }
  }
}

