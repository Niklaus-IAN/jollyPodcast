import 'package:flutter/foundation.dart';
import 'package:jollyapp/data/models/episode.dart';
import 'package:jollyapp/data/repositories/episode_repository.dart';
import 'package:jollyapp/utils/app_exceptions.dart';

class NewestEpisodesViewModel extends ChangeNotifier {
  final EpisodeRepository _episodeRepository = EpisodeRepository();

  bool _isLoading = false;
  String? _errorMessage;
  List<Episode> _episodes = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Episode> get episodes => _episodes;
  bool get isEmpty => !_isLoading && _episodes.isEmpty && _errorMessage == null;

  Future<void> fetchNewestEpisodes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _episodes = await _episodeRepository.getNewestEpisodes(limit: 20);
      _isLoading = false;
      notifyListeners();
    } on AppException catch (e) {
      _errorMessage = e.message;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load episodes';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

