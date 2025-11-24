import 'package:flutter/foundation.dart';
import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:jollyapp/data/models/episode.dart';
import 'package:jollyapp/services/audio_handler.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class PlayerViewModel extends ChangeNotifier {
  late final JollyAudioHandler _audioHandler;
  bool _isInitialized = false;
  
  Episode? _currentEpisode;
  bool _isPlaying = false;
  bool _isLoading = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  String? _errorMessage;

  Episode? get currentEpisode => _currentEpisode;
  bool get isPlaying => _isPlaying;
  bool get isLoading => _isLoading;
  Duration get duration => _duration;
  Duration get position => _position;
  String? get errorMessage => _errorMessage;
  double get progress => _duration.inMilliseconds > 0
      ? _position.inMilliseconds / _duration.inMilliseconds
      : 0.0;

  Future<void> initialize() async {
    if (_isInitialized) return;
    
    // Request notification permission for Android 13+ (optional - don't block if it fails)
    if (Platform.isAndroid) {
      try {
        final status = await Permission.notification.status;
        if (status.isDenied) {
          await Permission.notification.request();
        }
      } catch (e) {
        // Permission handler not available yet - continue anyway
        // Media notifications may still work without explicit permission
      }
    }
    
    final handler = await AudioService.init(
      builder: () => JollyAudioHandler(),
      config: AudioServiceConfig(
        androidNotificationChannelId: 'com.jollypocast.jollyapp.channel.audio',
        androidNotificationChannelName: 'Jolly Podcast Audio',
        androidNotificationChannelDescription: 'Audio playback controls',
        androidNotificationOngoing: true,
        androidStopForegroundOnPause: true,
        androidShowNotificationBadge: true,
      ),
    );
    
    _audioHandler = handler;
    _isInitialized = true;
    _setupListeners();
  }

  void _setupListeners() {
    _audioHandler.player.durationStream.listen((duration) {
      _duration = duration ?? Duration.zero;
      notifyListeners();
    });

    _audioHandler.player.positionStream.listen((position) {
      _position = position;
      notifyListeners();
    });

    _audioHandler.player.playerStateStream.listen((state) {
      _isLoading = state.processingState == ProcessingState.loading ||
                   state.processingState == ProcessingState.buffering;
      _isPlaying = state.playing;
      notifyListeners();
    });
  }

  Future<void> loadEpisode(Episode episode) async {
    try {
      if (!_isInitialized) {
        await initialize();
      }
      
      _currentEpisode = episode;
      _errorMessage = null;
      _isLoading = true;
      notifyListeners();

      await _audioHandler.loadEpisode(episode);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to load audio: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> play() async {
    try {
      if (!_isInitialized) {
        await initialize();
      }
      await _audioHandler.play();
    } catch (e) {
      _errorMessage = 'Failed to play: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<void> pause() async {
    try {
      if (!_isInitialized) {
        await initialize();
      }
      await _audioHandler.pause();
    } catch (e) {
      _errorMessage = 'Failed to pause: ${e.toString()}';
      notifyListeners();
    }
  }

  Future<void> seek(Duration position) async {
    try {
      if (!_isInitialized) {
        await initialize();
      }
      await _audioHandler.seek(position);
    } catch (e) {
      _errorMessage = 'Failed to seek: ${e.toString()}';
      notifyListeners();
    }
  }

  @override
  void dispose() {
    if (_isInitialized) {
      _audioHandler.stop();
    }
    super.dispose();
  }
}
