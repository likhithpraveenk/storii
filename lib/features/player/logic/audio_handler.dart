import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:rxdart/rxdart.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/app/models/chapter.dart';
import 'package:storii/features/android_auto/models/android_auto_media_id.dart';
import 'package:storii/features/player/logic/custom_media_icons.dart';
import 'package:storii/features/player/logic/position_resolver.dart';
import 'package:storii/features/player/models/app_audio_player.dart';
import 'package:storii/features/player/models/app_audio_source.dart';
import 'package:storii/features/player/models/app_playback_error.dart';
import 'package:storii/features/player/models/app_playback_state.dart';

enum AudioHandlerEvent {
  play,
  pause,
  seek,
  stop,
  complete,
  buffering,
  error,
  bufferingComplete,
}

class AppAudioHandler extends BaseAudioHandler {
  final AppAudioPlayer _player;
  PositionResolver resolver = PositionResolver.empty;

  final _eventController = StreamController<AudioHandlerEvent>.broadcast();
  final _errorController = StreamController<AppPlaybackError>.broadcast();

  final Duration Function() getSkipForward;
  final Duration Function() getSkipBackward;
  final bool Function() canSeekInOsNotification;
  final bool Function() canSkipInOsNotification;
  final bool Function() canSkipChapterInOsNotification;
  final bool Function() canStopInOsNotification;
  final bool Function() hardwareClickToSkipChapters;
  final bool Function() canSpeedInOsNotification;
  final Duration Function() getInterruptionSkipBackward;
  final Duration Function() getInterruptionLongSkipBackward;
  final Duration Function() getInterruptionLongSkipThreshold;

  // Android Auto
  final Future<List<MediaItem>> Function(
    String parentMediaId, [
    Map<String, dynamic>? options,
  ])
  loadChildren;
  final Future<void> Function({
    required String itemId,
    String? episodeId,
    required bool autoplay,
  })
  playItem;
  final Future<List<MediaItem>> Function(
    String query, [
    Map<String, dynamic>? options,
  ])
  searchFn;

  final Future<void> Function() restoreLastPlayed;
  bool _restoring = false;

  AppPlaybackStatus? _lastStatus;

  bool _pausedByInterruption = false;
  DateTime? _interruptionStartedAt;

  new({
    required this._player,
    required double speed,
    required this.getSkipForward,
    required this.getSkipBackward,
    required this.canSeekInOsNotification,
    required this.canSkipInOsNotification,
    required this.canSkipChapterInOsNotification,
    required this.canStopInOsNotification,
    required this.canSpeedInOsNotification,
    required this.getInterruptionSkipBackward,
    required this.getInterruptionLongSkipBackward,
    required this.getInterruptionLongSkipThreshold,
    required this.hardwareClickToSkipChapters,
    required this.loadChildren,
    required this.playItem,
    required this.searchFn,
    required this.restoreLastPlayed,
  }) {
    // initial playback event
    playbackState.add(PlaybackState(speed: speed));
    _player.stateStream.listen((state) {
      // log('state stream: $state');
      if (state.status == .completed) _eventController.add(.complete);
      if (state.status == .buffering) _eventController.add(.buffering);
      if (_lastStatus == .buffering && state.status == .ready) {
        _eventController.add(.bufferingComplete);
      }

      _lastStatus = state.status;

      _updatePlaybackState(state);

      if (state.error != null) {
        _handleError(state.error!);
      }

      if (state.isPlaying && _pausedByInterruption) {
        _pausedByInterruption = false;
        _interruptionStartedAt = null;
      }
    });

    setSpeed(speed);
    _initAudioSession();
  }

  Future<void> _initAudioSession() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.speech());

    session.interruptionEventStream.listen(_handleInterruption);
    session.becomingNoisyEventStream.listen((_) {
      if (_player.isPlaying) unawaited(pause());
    });
  }

  Future<void> _handleInterruption(AudioInterruptionEvent event) async {
    if (event.begin) {
      if (_player.isPlaying) {
        _pausedByInterruption = true;
        _interruptionStartedAt = DateTime.now();
        unawaited(pause());
      }
      return;
    }

    if (!_pausedByInterruption) return;
    _pausedByInterruption = false;
    final startedAt = _interruptionStartedAt;
    _interruptionStartedAt = null;

    final shortSkip = getInterruptionSkipBackward();
    final longSkip = getInterruptionLongSkipBackward();
    final longThreshold = getInterruptionLongSkipThreshold();

    Duration skip;
    if (longSkip > Duration.zero && longThreshold > Duration.zero) {
      final elapsed = startedAt != null
          ? DateTime.now().difference(startedAt)
          : Duration.zero;
      skip = elapsed > longThreshold ? longSkip : shortSkip;
    } else {
      skip = shortSkip;
    }

    await _seekRelative(-skip);
    await play();
  }

  void _updatePlaybackState(AppPlaybackState state) {
    if (state.status == .idle && state.error == null) return;

    final resolved = resolver.resolveChapterFromTrack(
      state.index,
      state.position,
    );
    if (resolved == null) {
      if (state.error != null) {
        playbackState.add(
          playbackState.value.copyWith(
            processingState: .error,
            errorMessage: state.error!.label,
          ),
        );
      }
      return;
    }

    final resolvedMediaItem = queue.value.elementAtOrNull(
      resolved.chapterIndex,
    );
    if (mediaItem.value != resolvedMediaItem) {
      mediaItem.add(resolvedMediaItem);
    }

    final resolvedBuffered =
        resolver.resolveChapterFromTrack(state.index, state.bufferedPosition) ??
        resolved;

    final controls = <MediaControl>[
      if (canSkipInOsNotification()) rewindMediaControl,
      .pause,
      .play,
      if (canSkipInOsNotification()) fastForwardMediaControl,
      if (canSkipChapterInOsNotification()) skipToNextMediaControl,
      if (canSkipChapterInOsNotification()) skipToPreviousMediaControl,
      if (canStopInOsNotification()) stopMediaControl,
      if (canSpeedInOsNotification()) speedMediaControl(_player.speed),
    ];

    final systemActions = <MediaAction>{
      if (canSeekInOsNotification()) .seek,
      .playPause,
      if (canSkipInOsNotification()) .rewind,
      if (canSkipInOsNotification()) .fastForward,
      if (canSkipChapterInOsNotification()) .skipToNext,
      if (canSkipChapterInOsNotification()) .skipToPrevious,
      if (canStopInOsNotification()) .stop,
      if (canSpeedInOsNotification()) .setSpeed,
    };

    playbackState.add(
      playbackState.value.copyWith(
        processingState: switch (state.status) {
          .error => .error,
          _ when state.error != null => .error,
          .idle => .idle,
          .buffering => .buffering,
          .ready => .ready,
          .completed => .completed,
        },
        playing: state.isPlaying,
        updatePosition: resolved.chapterPosition,
        bufferedPosition: resolvedBuffered.chapterPosition,
        speed: state.speed,
        queueIndex: resolved.chapterIndex,
        errorMessage: state.error?.name,
        controls: controls,
        systemActions: systemActions,
        androidCompactActionIndices: [
          if (canSkipInOsNotification()) 0,
          if (_player.isPlaying) 1 else 2,
          if (canSkipInOsNotification()) 3,
        ],
      ),
    );
  }

  void _handleError(AppPlaybackError type) {
    LogService.log(
      'Player error: ${type.label}',
      level: .error,
      source: 'AppAudioHandler',
    );

    _errorController.add(type);
    if (_isFatal(type)) _eventController.add(.error);
  }

  bool _isFatal(AppPlaybackError type) => switch (type) {
    .network => false,
    .source || .decoder || .unknown => true,
  };

  Stream<AppPlaybackStatus> get statusStream =>
      _player.stateStream.map((s) => s.status).distinct();

  Stream<AppPlaybackState> get stateStream => _player.stateStream.distinct();

  Stream<AudioHandlerEvent> get events => _eventController.stream;

  Stream<AppPlaybackError> get errors => _errorController.stream;

  // position for sync operations
  Duration get currentPosition =>
      resolver.globalPositionFromTrack(_player.index, _player.position);

  Stream<Duration> get positionStream => _player.positionStream
      .map(
        (position) => resolver.globalPositionFromTrack(_player.index, position),
      )
      .throttleTime(const Duration(milliseconds: 200));

  Stream<Duration> get chapterPositionStream => _player.positionStream
      .map(
        (position) =>
            resolver.chapterPositionFromTrack(_player.index, position),
      )
      .throttleTime(const Duration(milliseconds: 200));

  Stream<Chapter?> get currentChapterStream => _player.positionStream
      .map((position) => resolver.chapterFromTrack(_player.index, position))
      .distinct();

  @override
  Future<void> setSpeed(double speed) => _player.setSpeed(speed);

  Stream<double> get speedStream => _player.speedStream.distinct();

  @override
  Future<void> customAction(String name, [Map<String, dynamic>? extras]) async {
    if (name == 'cycleSpeed') {
      final current = _player.speed;
      final index = speedPresets.indexWhere((s) => (s - current).abs() < 0.01);
      final next = speedPresets[(index + 1) % speedPresets.length];
      await _player.setSpeed(next);
    }
  }

  double get volume => _player.state.volume;

  Stream<double> get volumeStream => _player.volumeStream;

  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0.0, 1.0));
  }

  Future<void> setSources(
    List<AppAudioSource> sources, {
    required int initialIndex,
    required Duration initialPosition,
  }) async {
    final trackItems = sources.map((s) => s.tag).toList();

    resolver = PositionResolver.from(trackItems);
    final chapterItems = resolver.chapters
        .map((c) => c.toMediaItem(trackItems.first))
        .toList();

    queue.add(chapterItems);

    await _player.setAudioSources(
      sources,
      initialIndex: initialIndex,
      initialPosition: initialPosition,
    );
  }

  @override
  Future<List<MediaItem>> getChildren(
    String parentMediaId, [
    Map<String, dynamic>? options,
  ]) => loadChildren(parentMediaId, options);

  @override
  Future<void> prepareFromMediaId(
    String mediaId, [
    Map<String, dynamic>? extras,
  ]) async {
    final parsed = AndroidAutoMediaId.parse(mediaId);
    switch (parsed) {
      case AndroidAutoMediaItem(:final id):
        await playItem(itemId: id, episodeId: null, autoplay: false);
      case AndroidAutoMediaEpisode(:final itemId, :final episodeId):
        await playItem(itemId: itemId, episodeId: episodeId, autoplay: false);
      default:
        break;
    }
  }

  @override
  Future<void> playFromMediaId(
    String mediaId, [
    Map<String, dynamic>? extras,
  ]) async {
    final parsed = AndroidAutoMediaId.parse(mediaId);
    switch (parsed) {
      case AndroidAutoMediaItem(:final id):
        await playItem(itemId: id, episodeId: null, autoplay: true);
      case AndroidAutoMediaEpisode(:final itemId, :final episodeId):
        await playItem(itemId: itemId, episodeId: episodeId, autoplay: true);
      default:
        break;
    }
  }

  @override
  Future<void> playFromSearch(
    String query, [
    Map<String, dynamic>? extras,
  ]) async {
    final results = await search(query);
    if (results.isNotEmpty) {
      await playFromMediaId(results.first.id, extras);
    }
  }

  @override
  Future<List<MediaItem>> search(
    String query, [
    Map<String, dynamic>? extras,
  ]) => searchFn(query, extras);

  Future<void> togglePlay() async {
    if (_player.isPlaying) {
      await pause();
    } else {
      await play();
    }
  }

  @override
  Future<void> play() async {
    if (queue.value.isEmpty) {
      await _restoreLastPlayed();
      return;
    }
    _eventController.add(.play);
    await _player.play();
  }

  Future<void> _restoreLastPlayed() async {
    if (_restoring) return;
    _restoring = true;
    playbackState.add(
      playbackState.value.copyWith(processingState: .loading, playing: true),
    );
    try {
      await restoreLastPlayed();
    } catch (e, st) {
      LogService.log(
        'restoring last played failed',
        source: 'AppAudioHandler',
        level: .error,
        originalError: e,
        stackTrace: st,
      );
    } finally {
      _restoring = false;
      if (queue.value.isEmpty) {
        playbackState.add(
          playbackState.value.copyWith(processingState: .idle, playing: false),
        );
      }
    }
  }

  @override
  Future<void> pause() async {
    _eventController.add(.pause);
    await _player.pause();
  }

  @override
  Future<void> fastForward() => _seekRelative(getSkipForward());

  @override
  Future<void> rewind() => _seekRelative(-getSkipBackward());

  Future<void> _seekRelative(Duration offset) async {
    await seek(playbackState.value.position + offset);
  }

  Future<void> seekFromGlobalPosition(Duration position) async {
    final result = resolver.chapterPositionFromGlobal(position);
    final target = resolver.resolveSeek(
      result.chapterIndex,
      result.chapterPosition,
    );
    if (target != null) {
      await _player.seek(target.trackPosition, index: target.trackIndex);
      _eventController.add(.seek);
    }
  }

  @override
  Future<void> seek(Duration position) async {
    if (queue.value.isEmpty) return;

    final chapterIndex = playbackState.value.queueIndex ?? 0;
    final target = resolver.resolveSeek(chapterIndex, position);

    if (target != null) {
      await _player.seek(target.trackPosition, index: target.trackIndex);
      _eventController.add(.seek);
    }
  }

  @override
  Future<void> click([MediaButton button = .media]) async {
    switch (button) {
      case .media:
        await togglePlay();
      case .next:
        if (hardwareClickToSkipChapters()) {
          await skipToNext();
        } else {
          await fastForward();
        }
      case .previous:
        if (hardwareClickToSkipChapters()) {
          await skipToPrevious();
        } else {
          await rewind();
        }
    }
  }

  Future<void> seekToStart() async {
    await _player.seek(Duration.zero, index: 0);
    await play();
  }

  @override
  Future<void> skipToNext() async {
    final result = resolver.chapterPositionFromGlobal(currentPosition);
    final next = result.chapterIndex + 1;

    if (next < queue.value.length) {
      await skipToQueueItem(next);
    }
  }

  static const skipToPreviousBuffer = Duration(seconds: 3);

  @override
  Future<void> skipToPrevious() async {
    final result = resolver.chapterPositionFromGlobal(currentPosition);
    if (result.chapterPosition > skipToPreviousBuffer ||
        result.chapterIndex == 0) {
      await skipToQueueItem(result.chapterIndex);
    } else {
      await skipToQueueItem(result.chapterIndex - 1);
    }
  }

  @override
  Future<void> skipToQueueItem(int index) async {
    final target = resolver.resolveSeek(index, Duration.zero);
    if (target != null) {
      await _player.seek(target.trackPosition, index: target.trackIndex);
      _eventController.add(.seek);
    }
  }

  @override
  Future<void> stop() async {
    _eventController.add(.stop);
    await super.stop();
    await _player.stop();
    queue.add([]);
    mediaItem.add(null);
    resolver = PositionResolver.empty;
  }

  @override
  Future<void> onNotificationDeleted() => stop();

  @override
  Future<void> onTaskRemoved() => stop();

  Future<void> dispose() async {
    await _eventController.close();
    await _errorController.close();
    await _player.dispose();
  }
}
