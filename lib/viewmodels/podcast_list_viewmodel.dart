import 'package:flutter/foundation.dart';
import 'package:jollyapp/data/models/podcast.dart';
import 'package:jollyapp/data/repositories/podcast_repository.dart';
import 'package:jollyapp/utils/app_exceptions.dart';

class PodcastListViewModel extends ChangeNotifier {
  final PodcastRepository _podcastRepository = PodcastRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<Podcast> _podcasts = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Podcast> get podcasts => _podcasts;
  bool get isEmpty => !_isLoading && _podcasts.isEmpty && _errorMessage == null;

  Future<void> fetchPodcasts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _podcasts = await _podcastRepository.getTopPodcasts();
      _isLoading = false;
      notifyListeners();
    } on AppException catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load podcasts';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

