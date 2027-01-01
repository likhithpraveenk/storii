import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/storage/hive/boxes.dart';
import 'package:storii/storage/local/progress_store.dart';

MediaProgress _progress(String itemId, {required int at, required int hour}) =>
    MediaProgress(
      id: 'progress-$itemId',
      libraryItemId: itemId,
      currentTime: Duration(minutes: at),
      lastUpdate: DateTime(2026, 1, 1, hour),
    );

void main() {
  const store = ProgressStore(userId: 'user');
  late Directory dir;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('progress_store');
    Hive.init(dir.path);
    await Hive.openLazyBox<String>(userMediaProgressBoxName);
  });

  tearDown(() async {
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  Future<Map<String, int?>> saved() async => (await store.getAll()).map(
    (id, p) => MapEntry(id, p.currentTime?.inMinutes),
  );

  test('an older list does not move saved progress back', () async {
    await store.put(_progress('played', at: 90, hour: 3));
    await store.put(_progress('started-since', at: 20, hour: 3));

    await store.putAll([_progress('played', at: 10, hour: 1)], prune: false);

    expect(await saved(), {'played': 90, 'started-since': 20});
  });

  test('a newer list replaces saved progress, even further back', () async {
    await store.put(_progress('restarted', at: 90, hour: 1));

    await store.putAll([_progress('restarted', at: 0, hour: 2)], prune: true);

    expect(await saved(), {'restarted': 0});
  });

  test('pruning removes progress missing from the list', () async {
    await store.put(_progress('kept', at: 10, hour: 1));
    await store.put(_progress('removed', at: 20, hour: 1));
    await const ProgressStore(userId: 'other')
        .put(_progress('theirs', at: 30, hour: 1));

    await store.putAll([_progress('kept', at: 10, hour: 1)], prune: true);

    expect(await saved(), {'kept': 10});
    expect(
      await const ProgressStore(userId: 'other').getAll(),
      contains('theirs'),
    );
  });
}
