import 'package:audio_service/audio_service.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/models/chapter.dart';
import 'package:storii/app/repositories/item_repository.dart';
import 'package:storii/features/android_auto/logic/android_auto_extensions.dart';
import 'package:storii/features/player/models/app_audio_source.dart';
import 'package:storii/shared/helpers/abs_model_extensions.dart';
import 'package:storii/shared/helpers/audio_mime_helper.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:uuid/uuid.dart';

extension PlaybackSessionX on PlaybackSession {
  String get mediaItemIdKey =>
      episodeId != null ? '$libraryItemId$episodeId' : libraryItemId;

  Future<List<AppAudioSource>> toAudioSources(
    ItemRepository? repo, {
    String? coverPath,
    Map<int, String> localPaths = const {},
    bool forAndroidAuto = false,
  }) async {
    Uri? coverUri;
    if (coverPath != null) {
      coverUri = Uri.file(coverPath);
    } else {
      coverUri = repo?.resolveCoverUri(libraryItemId);
    }
    final coverUriForPlayback = forAndroidAuto && coverUri != null
        ? await wrapContentUri(coverUri)
        : coverUri;
    Duration accumulated = Duration.zero;
    final sources = <AppAudioSource>[];

    List<Map<String, dynamic>> jsonChapters;
    if (chapters.isNotEmpty) {
      jsonChapters = chapters
          .asMap()
          .entries
          .map(
            (entry) => Chapter(
              index: entry.key,
              start: entry.value.start,
              end: entry.value.end,
              title: entry.value.title,
              subtitle: displayTitle ?? l10n.noTitle,
            ).toJson(),
          )
          .toList();
    } else {
      jsonChapters =
          audioTracks
              ?.asMap()
              .entries
              .map(
                (entry) => Chapter(
                  index: entry.key,
                  start: entry.value.startOffset,
                  end: entry.value.startOffset + entry.value.duration,
                  title: entry.value.title,
                  subtitle: displayAuthor ?? l10n.noAuthor,
                ).toJson(),
              )
              .toList() ??
          [];
    }

    for (final (index, track) in (audioTracks ?? <AudioTrack>[]).indexed) {
      final startOffset = accumulated;
      accumulated += track.duration;

      final localPath = localPaths[track.index];
      final isLocal = localPath != null;

      final Uri uri;
      if (isLocal) {
        uri = localPath.startsWith('content:')
            ? Uri.parse(localPath)
            : Uri.file(localPath);
      } else {
        final resolved = repo?.resolveTrackUri(this, track);
        if (resolved == null) {
          throw StateError(
            'Missing URI for track index=${track.index} title=${track.title}; '
            '$displayTitle.\n'
            'no ItemRepository was provided and no local path was resolved',
          );
        }
        uri = resolved;
      }

      final isEpisode = mediaType == .podcast && episodeId != null;

      final tag = MediaItem(
        id: track.contentUrl,
        title: displayTitle ?? l10n.noTitle,
        artist: displayAuthor,
        duration: track.duration,
        album: isEpisode
            ? mediaMetadata?.title
            : mediaMetadata?.mapOrNull(book: (b) => b.seriesName),
        artUri: coverUriForPlayback,
        extras: {
          if (index == 0) 'chapters': jsonChapters,
          'startOffset': startOffset.inMicroseconds,
          'itemId': libraryItemId,
          if (isEpisode) 'episodeId': episodeId,
          'isLocal': isLocal,
          'totalDuration': duration.inMicroseconds,
        },
      );

      final mimeType = AudioMimeHelper.resolve(
        track.mimeType,
        track.contentUrl,
      );
      final capability = AudioMimeHelper.getPlaybackCapability(mimeType);

      if (capability == .unsupported) {
        throw FormatException('Unsupported audio format ${mimeType.name}');
      }

      final source = AppAudioSource(
        uri: uri,
        tag: tag,
        duration: duration,
        type: mimeType,
      );

      sources.add(source);
    }
    return sources;
  }

  (int, Duration) getIndexAndOffset([Duration? position]) {
    final target = position ?? currentTime ?? .zero;
    var accumulated = Duration.zero;
    final tracks = audioTracks ?? [];
    for (var i = 0; i < tracks.length; i++) {
      final trackLen = tracks[i].duration;
      if (target < accumulated + trackLen) {
        return (i, target - accumulated);
      }
      accumulated += trackLen;
    }
    return (0, Duration.zero);
  }

  (int, Duration) chapterToTrackOffset(BookChapter chapter) {
    var accumulated = Duration.zero;
    final tracks = audioTracks ?? [];
    for (var i = 0; i < tracks.length; i++) {
      final trackLen = tracks[i].duration;
      if (chapter.start < accumulated + trackLen) {
        return (i, chapter.start - accumulated);
      }
      accumulated += trackLen;
    }
    return (0, Duration.zero);
  }

  bool get isPodcastEpisode => episodeId != null;

  bool get isBook => episodeId == null;

  PlaybackSession get stripped => copyWith(
    user: null,
    audioTracks: [],
    libraryItem: null,
    mediaMetadata: episodeId != null
        ? const MediaMetadata.podcast()
        : const MediaMetadata.book(),
    chapters: [],
  );

  double? get localProgress => playMethod == .local && duration > Duration.zero
      ? ((currentTime?.inMilliseconds ?? 0) / duration.inMilliseconds).clamp(
          0.0,
          1.0,
        )
      : null;

  MediaProgress toMediaProgress() {
    final progress = duration > .zero
        ? ((currentTime?.inMilliseconds ?? 0) / duration.inMilliseconds).clamp(
            0.0,
            1.0,
          )
        : 0.0;
    return MediaProgress(
      id: id,
      libraryItemId: libraryItemId,
      currentTime: currentTime,
      duration: duration,
      episodeId: episodeId,
      lastUpdate: updatedAt,
      progress: progress,
      isFinished: progress == 1,
      startedAt: startedAt,
      finishedAt: progress == 1 ? updatedAt : null,
    );
  }
}

extension ToPlaybackSession on LibraryItem {
  PlaybackSession toPlaybackSession(
    String userId, {
    ClientDeviceInfo? deviceInfo,
    String? episodeId,
    required Duration currentOffset,
  }) {
    final now = DateTime.now();
    final today = DayOfTheWeek.byValue[now.weekday % 7]!.name;
    final Duration thisDuration;
    final String? thisTitle;
    final List<AudioTrack> sessionTracks;
    if (isPodcast) {
      final episode = episodes.firstWhereOrNull((e) => e.id == episodeId);
      thisDuration = episode?.duration ?? Duration.zero;
      thisTitle = episode?.title;
      sessionTracks = episode?.audioTrack != null
          ? [episode!.audioTrack!]
          : <AudioTrack>[];
    } else {
      thisDuration = duration;
      thisTitle = title;
      sessionTracks = tracks;
    }

    return PlaybackSession(
      id: const Uuid().v4(),
      userId: userId,
      libraryId: libraryId,
      libraryItemId: id,
      mediaType: mediaType,
      mediaMetadata: media.metadata,
      chapters: chapters(episodeId),
      displayTitle: thisTitle,
      displayAuthor: authorName,
      duration: thisDuration,
      playMethod: .local,
      mediaPlayer: kMediaPlayer,
      date: now.fString(format: 'yyyy-MM-dd'), //! use server format
      dayOfWeek: today,
      timeListening: Duration.zero,
      startTime: currentOffset,
      currentTime: currentOffset,
      startedAt: now,
      updatedAt: now,
      audioTracks: sessionTracks,
      libraryItem: this,
      deviceInfo: deviceInfo?.toDeviceInfo(),
      episodeId: episodeId,
    );
  }
}
