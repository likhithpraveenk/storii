import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/queue_providers.dart';
import 'package:storii/features/player/logic/session_notifier.dart';

class AndroidAutoPlayback {
  new(this._container);

  final ProviderContainer _container;

  Future<void> playItem({
    required String itemId,
    String? episodeId,
    required bool autoplay,
  }) async {
    try {
      if (autoplay && _isPausedOnSameItem(itemId, episodeId)) {
        await audioHandler.play();
        return;
      }
      await _container
          .read(queueProvider.notifier)
          .play(
            itemId: itemId,
            episodeId: episodeId,
            forAndroidAuto: true,
            autoplay: autoplay,
          );
    } catch (e, st) {
      LogService.log(
        'Android Auto play failed: $e',
        level: .error,
        source: 'AndroidAutoPlayback',
        originalError: e,
        stackTrace: st,
      );
    }
  }

  bool _isPausedOnSameItem(String itemId, String? episodeId) {
    final session = _container.read(sessionProvider);
    return session?.libraryItemId == itemId &&
        session?.episodeId == episodeId &&
        !_container.read(isPlayingProvider);
  }
}
