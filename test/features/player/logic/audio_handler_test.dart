import 'dart:async';

import 'package:audio_service/audio_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storii/features/player/logic/audio_handler.dart';
import 'package:storii/features/player/models/app_audio_player.dart';
import 'package:storii/features/player/models/app_audio_source.dart';
import 'package:storii/features/player/models/app_playback_state.dart';

import '../../../helpers/init_globals.dart';

class _FakePlayer implements AppAudioPlayer {
  int playCalls = 0;

  @override
  int? get index => null;
  @override
  Duration get position => Duration.zero;
  @override
  AppPlaybackState get state => const AppPlaybackState();
  @override
  double get speed => 1;
  @override
  bool get isPlaying => false;

  @override
  Stream<AppPlaybackState> get stateStream => const Stream.empty();
  @override
  Stream<Duration> get positionStream => const Stream.empty();
  @override
  Stream<double> get volumeStream => const Stream.empty();
  @override
  Stream<double> get speedStream => const Stream.empty();

  @override
  Future<void> play() async => playCalls++;
  @override
  Future<void> pause() async {}
  @override
  Future<void> stop() async {}
  @override
  Future<void> seek(Duration position, {int? index}) async {}
  @override
  Future<void> setSpeed(double speed) async {}
  @override
  Future<void> setVolume(double volume) async {}
  @override
  Future<void> dispose() async {}
  @override
  Future<void> setAudioSources(
    List<AppAudioSource> sources, {
    required int initialIndex,
    required Duration initialPosition,
  }) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.ryanheise.audio_session'),
          (_) async => null,
        );
    await initGlobals();
  });
  tearDownAll(disposeGlobals);

  AppAudioHandler createHandler(
    _FakePlayer player,
    Future<void> Function() restoreLastPlayed,
  ) => AppAudioHandler(
    player: player,
    speed: 1,
    getSkipForward: () => Duration.zero,
    getSkipBackward: () => Duration.zero,
    canSeekInOsNotification: () => true,
    canSkipInOsNotification: () => true,
    canSkipChapterInOsNotification: () => true,
    canStopInOsNotification: () => true,
    canSpeedInOsNotification: () => true,
    getInterruptionSkipBackward: () => Duration.zero,
    getInterruptionLongSkipBackward: () => Duration.zero,
    getInterruptionLongSkipThreshold: () => Duration.zero,
    hardwareClickToSkipChapters: () => false,
    loadChildren: (_, [_]) async => [],
    playItem: ({required itemId, episodeId, required autoplay}) async {},
    searchFn: (_, [_]) async => [],
    restoreLastPlayed: restoreLastPlayed,
  );

  const item = MediaItem(id: 'item-1', title: 'Test Book');

  test('play with an empty queue restores the last played item once', () async {
    final restored = Completer<void>();
    final player = _FakePlayer();
    var restoreCalls = 0;
    final handler = createHandler(player, () {
      restoreCalls++;
      return restored.future;
    });

    final first = handler.click();
    final second = handler.click();

    expect(restoreCalls, 1);
    expect(handler.playbackState.value.playing, isTrue);
    expect(
      handler.playbackState.value.processingState,
      AudioProcessingState.loading,
    );

    handler.queue.add([item]);
    restored.complete();
    await Future.wait([first, second]);

    expect(player.playCalls, 0);
    expect(handler.playbackState.value.playing, isTrue);
  });

  test('failed restore goes back to idle and can be retried', () async {
    var restoreCalls = 0;
    final handler = createHandler(_FakePlayer(), () async {
      restoreCalls++;
      throw Exception('offline');
    });

    await handler.play();

    expect(handler.playbackState.value.playing, isFalse);
    expect(
      handler.playbackState.value.processingState,
      AudioProcessingState.idle,
    );

    await handler.play();
    expect(restoreCalls, 2);
  });

  test('play with a loaded queue plays without restoring', () async {
    final player = _FakePlayer();
    var restoreCalls = 0;
    final handler = createHandler(player, () async => restoreCalls++);
    handler.queue.add([item]);

    await handler.play();

    expect(player.playCalls, 1);
    expect(restoreCalls, 0);
  });
}
