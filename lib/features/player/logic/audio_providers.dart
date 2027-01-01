import 'dart:async';
import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/app/models/chapter.dart';
import 'package:storii/app/providers/authenticated_user_provider.dart';
import 'package:storii/app/providers/is_background_provider.dart';
import 'package:storii/app/providers/repository_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/app/repositories/item_repository.dart';
import 'package:storii/features/downloads/logic/cover_helper.dart';
import 'package:storii/features/downloads/logic/storage_service_provider.dart';
import 'package:storii/features/item/logic/item_detail_provider.dart';
import 'package:storii/features/player/logic/audio_handler.dart';
import 'package:storii/features/player/logic/offline_playback.dart';
import 'package:storii/features/player/logic/player_providers.dart';
import 'package:storii/features/player/logic/session_extensions.dart';
import 'package:storii/features/player/logic/session_notifier.dart';
import 'package:storii/features/player/models/app_playback_error.dart';
import 'package:storii/features/player/models/app_playback_state.dart';
import 'package:storii/shared/helpers/abs_model_extensions.dart';
import 'package:storii/shared/helpers/app_error.dart';
import 'package:storii/shared/helpers/ref_extensions.dart';
import 'package:storii/storage/local/downloads_store.dart';
import 'package:storii/storage/local/speed_store.dart';

part 'audio_providers.g.dart';

late final AppAudioHandler audioHandler;

@riverpod
Stream<AudioHandlerEvent> audioHandlerEvents(Ref ref) {
  return audioHandler.events.map((e) {
    log('audio handler event: ${e.name}');
    return e;
  });
}

@riverpod
Stream<AppPlaybackError> playbackErrors(Ref ref) => audioHandler.errors;

@riverpod
Stream<AppPlaybackState> playbackState(Ref ref) {
  return audioHandler.stateStream;
}

@riverpod
Stream<AppPlaybackStatus> playbackStatus(Ref ref) {
  return audioHandler.stateStream.map((s) => s.status);
}

@riverpod
bool isPlaying(Ref ref) {
  return ref.watch(
    playbackStateProvider.select((s) => s.value?.isPlaying == true),
  );
}

@riverpod
Stream<bool> isPlayingStream(Ref ref) {
  return audioHandler.stateStream.map((s) => s.isPlaying);
}

@riverpod
Stream<Duration> globalPosition(Ref ref) {
  final isBackground = ref.watch(isBackgroundProvider);
  if (isBackground) return const Stream.empty();
  return audioHandler.positionStream;
}

@riverpod
Stream<Duration> chapterPosition(Ref ref) {
  final isBackground = ref.watch(isBackgroundProvider);
  if (isBackground) return const Stream.empty();
  return audioHandler.chapterPositionStream;
}

@riverpod
Stream<Chapter?> currentChapter(Ref ref) {
  final isBackground = ref.watch(isBackgroundProvider);
  if (isBackground) return const Stream.empty();
  return audioHandler.currentChapterStream;
}

@riverpod
List<Chapter> chapterList(Ref ref) => audioHandler.resolver.chapters;

@riverpod
Duration totalDuration(Ref ref) {
  final session = ref.watch(sessionProvider);
  if (session == null) return Duration.zero;

  return session.duration;
}

@riverpod
({Duration duration, Duration position}) displayProgress(Ref ref) {
  final showChapterSlider = ref.watch(showChapterProgressSliderProvider);
  final chapter = ref.watch(currentChapterProvider).value;
  final chapterPosition = ref.watch(chapterPositionProvider).value;
  final globalPosition =
      ref.watch(globalPositionProvider).value ?? Duration.zero;
  final totalDuration = ref.watch(totalDurationProvider);

  if (!showChapterSlider) {
    return (duration: totalDuration, position: globalPosition);
  }
  return (
    duration: chapter?.duration ?? Duration.zero,
    position: chapterPosition ?? Duration.zero,
  );
}

class AudioPlayerState {
  final String? loadingItemId;
  final String? loadingEpisodeId;

  const new({this.loadingItemId, this.loadingEpisodeId});
}

@Riverpod(keepAlive: true)
class AudioPlayerNotifier extends _$AudioPlayerNotifier {
  @override
  AudioPlayerState build() => const AudioPlayerState();

  Future<void> play({
    required String itemId,
    String? episodeId,
    BookChapter? chapter,
    Duration? initialPosition,
    bool forAndroidAuto = false,
    bool autoplay = true,
  }) async {
    state = AudioPlayerState(
      loadingItemId: itemId,
      loadingEpisodeId: episodeId,
    );
    try {
      final download = await ref
          .read(downloadsStoreProvider)
          .get(mediaItemIdKey(itemId, episodeId));
      final isFullyDownloaded =
          download != null &&
          download.isComplete &&
          await isItemFullyDownloaded(
            item: download,
            service: ref.read(storageServiceForItemProvider(download)),
          );

      final PlaybackSession session;
      ItemRepository? repo;

      if (isFullyDownloaded) {
        final item = await ref.readLoaded(itemDetailProvider(itemId).future);
        final user = ref.read(currentUserProvider);
        final isSameUser = download.userId == user?.id;
        session = await ref
            .read(sessionProvider.notifier)
            .createLocal(
              item: item,
              episodeId: episodeId,
              isSameUser: isSameUser,
            );
      } else {
        final user = await ref.read(authenticatedUserProvider.future);
        repo = ref.read(itemRepositoryProvider(user));
        session = await ref
            .read(sessionProvider.notifier)
            .create(itemId: itemId, episodeId: episodeId);
      }

      final (index, position) = (chapter != null)
          ? session.chapterToTrackOffset(chapter)
          : session.getIndexAndOffset(initialPosition);

      final downloadItem = await ref
          .read(downloadsStoreProvider)
          .get(mediaItemIdKey(session.libraryItemId, session.episodeId));
      final Map<int, String> localPaths;
      final String? coverPath;
      if (downloadItem == null) {
        localPaths = {};
        coverPath = null;
      } else {
        (localPaths, coverPath) = await resolveLocalPaths(
          session: session,
          downloadItem: downloadItem,
          service: ref.read(storageServiceForItemProvider(downloadItem)),
          coverHelper: ref.read(coverHelperProvider),
        );
      }

      if (localPaths.isEmpty && isFullyDownloaded) {
        LogService.log(
          'item marked fully downloaded but resolved 0 local tracks for ${session.displayTitle}',
          source: 'AudioPlayerNotifier',
        );
      }

      final sources = session.toAudioSources(
        repo,
        localPaths: localPaths,
        coverPath: coverPath,
        forAndroidAuto: forAndroidAuto,
      );

      await audioHandler.setSources(
        sources,
        initialIndex: index,
        initialPosition: position,
      );

      state = const AudioPlayerState();
      try {
        await audioHandler.statusStream
            .firstWhere((s) => s == .ready)
            .timeout(const Duration(seconds: 10));
        if (autoplay) {
          await audioHandler.play();
        }
      } on TimeoutException {
        LogService.log(
          'timeout: audio handler not ready',
          level: .warning,
          source: 'AudioPlayerNotifier',
        );
      }
    } catch (e, st) {
      final error = AppError.from(e, st);
      LogService.log(
        'playing failed: ${error.message}',
        source: 'AudioPlayerNotifier',
        level: .error,
        stackTrace: error.stackTrace,
        originalError: error.originalError,
      );
      state = const AudioPlayerState();
      throw error;
    }
  }
}

@riverpod
void playerStateWatcher(Ref ref) {
  // to catch background playback start (widget/AA)
  final session = ref.read(sessionProvider);
  final playerVisible = ref.read(playerViewStateProvider) != .hidden;
  if (session != null && !playerVisible) {
    Future.microtask(() => ref.read(playerModeProvider.notifier).toMini());
  }

  ref.listen(sessionProvider, (_, next) {
    final playerVisible = ref.read(playerViewStateProvider) != .hidden;
    final playerMode = ref.read(playerModeProvider.notifier);

    if (next != null && !playerVisible) {
      final isLoading = ref.read(
        audioPlayerProvider.select((s) => s.loadingItemId != null),
      );
      if (isLoading) {
        playerMode.toFull();
      } else {
        playerMode.toMini();
      }
      return;
    }

    if (next == null && playerVisible) {
      playerMode.toHidden();
      return;
    }
  });
}

@riverpod
Stream<double> volume(Ref ref) => audioHandler.volumeStream;

@riverpod
Stream<double> speedStream(Ref ref) => audioHandler.speedStream;

@riverpod
class VolumeControl extends _$VolumeControl {
  @override
  double build() => audioHandler.volume;

  Future<void> setVolume(double volume) async {
    state = volume;
    await audioHandler.setVolume(volume);
  }
}

@riverpod
class LocalSpeed extends _$LocalSpeed {
  @override
  double build() {
    final session = ref.watch(sessionProvider);
    if (session == null) return ref.watch(speedProvider);
    final storedSpeed = ref
        .read(speedStoreProvider)
        .getSpeed(session.libraryItemId);
    return storedSpeed ?? ref.watch(speedProvider);
  }

  Future<void> setSpeed(double speed) async {
    final session = ref.read(sessionProvider);
    if (session != null) {
      await ref
          .read(speedStoreProvider)
          .saveSpeed(session.libraryItemId, speed);
    }
    state = speed;
  }
}

@riverpod
void audioSettingsWatcher(Ref ref) {
  ref.listen(localSpeedProvider, (_, next) {
    audioHandler.setSpeed(next);
  });
  ref.listen(speedStreamProvider, (_, next) {
    final speed = next.value;
    if (speed != null) {
      ref.read(localSpeedProvider.notifier).setSpeed(speed);
    }
  });
}
