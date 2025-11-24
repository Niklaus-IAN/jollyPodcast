import 'package:audio_service/audio_service.dart';
import 'package:just_audio/just_audio.dart';
import 'package:jollyapp/data/models/episode.dart';

class JollyAudioHandler extends BaseAudioHandler
    with QueueHandler, SeekHandler {
  final AudioPlayer _player = AudioPlayer();

  JollyAudioHandler() {
    _player.playbackEventStream.map(_transformEvent).pipe(playbackState);
  }

  PlaybackState _transformEvent(PlaybackEvent event) {
    return PlaybackState(
      controls: [
        MediaControl.skipToPrevious,
        if (_player.playing) MediaControl.pause else MediaControl.play,
        MediaControl.skipToNext,
      ],
      systemActions: const {
        MediaAction.seek,
        MediaAction.seekForward,
        MediaAction.seekBackward,
      },
      androidCompactActionIndices: const [0, 1, 2],
      processingState: _transformProcessingState(_player.processingState),
      playing: _player.playing,
      updatePosition: _player.position,
      updateTime: DateTime.now(),
      bufferedPosition: _player.bufferedPosition,
      speed: _player.speed,
      queueIndex: event.currentIndex,
    );
  }

  AudioProcessingState _transformProcessingState(ProcessingState state) {
    switch (state) {
      case ProcessingState.idle:
        return AudioProcessingState.idle;
      case ProcessingState.loading:
        return AudioProcessingState.loading;
      case ProcessingState.buffering:
        return AudioProcessingState.buffering;
      case ProcessingState.ready:
        return AudioProcessingState.ready;
      case ProcessingState.completed:
        return AudioProcessingState.completed;
    }
  }

  Future<void> loadEpisode(Episode episode) async {
    try {
      final item = MediaItem(
        id: episode.id.toString(),
        title: episode.title,
        artist: episode.podcast?.title ?? 'Unknown',
        artUri: episode.pictureUrl != null
            ? Uri.parse(episode.pictureUrl!)
            : null,
        duration: episode.duration != null
            ? Duration(seconds: episode.duration!)
            : null,
      );

      mediaItem.value = item;

      await _player.setAudioSource(
        AudioSource.uri(Uri.parse(episode.contentUrl)),
      );
    } catch (e) {
      // Error loading episode - will be handled by PlayerViewModel
    }
  }

  @override
  Future<void> play() => _player.play();

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) => _player.seek(position);

  @override
  Future<void> skipToNext() async {
    // Implement if you have a queue
  }

  @override
  Future<void> skipToPrevious() async {
    // Implement if you have a queue
  }

  @override
  Future<void> stop() async {
    await _player.stop();
    await super.stop();
  }

  AudioPlayer get player => _player;

  @override
  Future<void> onTaskRemoved() async {
    await stop();
    await super.onTaskRemoved();
  }
}
