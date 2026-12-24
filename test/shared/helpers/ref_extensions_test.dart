import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storii/shared/helpers/ref_extensions.dart';

class _Offline extends Notifier<bool> {
  @override
  bool build() => false;

  void set() => state = true;
}

void main() {
  final refProvider = Provider<Ref>((ref) => ref);

  test(
    'readLoaded completes when the provider is invalidated mid-load',
    () async {
      final offlineProvider = NotifierProvider<_Offline, bool>(_Offline.new);
      final itemProvider = FutureProvider<String>((ref) async {
        if (ref.watch(offlineProvider)) return 'local';
        return Completer<String>().future;
      });
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final item = container.read(refProvider).readLoaded(itemProvider.future);
      await pumpEventQueue();
      container.read(offlineProvider.notifier).set();

      expect(await item.timeout(const Duration(seconds: 1)), 'local');
    },
  );

  test('readLoaded keeps an auto-dispose provider until it loads', () async {
    final sourceProvider = StreamProvider.autoDispose<int>(
      (ref) => Stream.fromFuture(Future.delayed(Duration.zero, () => 5)),
    );
    var disposed = false;
    final positionProvider = FutureProvider.autoDispose<int>((ref) {
      ref.onDispose(() => disposed = true);
      return ref.watch(sourceProvider.selectAsync((v) => v));
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(
      await container.read(refProvider).readLoaded(positionProvider.future),
      5,
    );
    await pumpEventQueue();
    expect(disposed, isTrue);
  });
}
