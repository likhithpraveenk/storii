import 'package:audio_service/audio_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/app/providers/authenticated_user_provider.dart';
import 'package:storii/app/providers/repository_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/app/repositories/item_repository.dart';
import 'package:storii/features/android_auto/logic/android_auto_extensions.dart';
import 'package:storii/features/android_auto/logic/android_auto_paging.dart';
import 'package:storii/features/android_auto/logic/android_auto_providers.dart';
import 'package:storii/features/android_auto/models/android_auto_media_id.dart';
import 'package:storii/features/downloads/logic/cover_helper.dart';
import 'package:storii/features/home/logic/shelves_provider.dart';
import 'package:storii/features/item/logic/item_detail_provider.dart';
import 'package:storii/features/library/logic/library_filters_provider.dart';
import 'package:storii/shared/helpers/abs_model_extensions.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:storii/storage/local/downloaded_items_store.dart';
import 'package:storii/storage/local/downloads_store.dart';

class AndroidAutoBrowser {
  new(this._container);

  final ProviderContainer _container;

  static const _groupKey =
      'android.media.browse.CONTENT_STYLE_GROUP_TITLE_HINT';

  Future<List<MediaItem>> loadChildren(
    String parentMediaId, [
    Map<String, dynamic>? options,
  ]) {
    return _guard('load children of $parentMediaId', () async {
      final nodes = await _container.read(
        androidAutoTopLevelNodesProvider.future,
      );

      if (parentMediaId == AudioService.browsableRootId) {
        return _page([
          for (final n in nodes)
            MediaItem(id: n.kind.name, title: n.title, playable: n.playable),
        ], options);
      }

      final node = nodes.firstWhereOrNull((n) => n.kind.name == parentMediaId);
      if (node != null) {
        return switch (node.kind) {
          .home => _loadHome(options),
          .downloads => _loadDownloads(options),
          .library => _loadLibrary(options),
        };
      }

      return switch (AndroidAutoMediaId.parse(parentMediaId)) {
        AndroidAutoMediaItem(:final id, :final fromDownloads) =>
          _loadItemChildren(id, fromDownloads, options),
        _ => <MediaItem>[],
      };
    });
  }

  Future<List<MediaItem>> search(
    String query, [
    Map<String, dynamic>? options,
  ]) {
    return _guard('search', () async {
      final libraryId = _container.read(currentLibraryProvider)?.id;
      if (libraryId == null || query.trim().isEmpty) return [];

      final user = await _container.read(authenticatedUserProvider.future);
      final result = await _container
          .read(libraryRepositoryProvider(user))
          .search(libraryId, query: query);

      return _fromLibraryItems(<LibraryItem>[
        ...result.book,
        ...result.podcast,
        ...result.episodes,
      ], options);
    });
  }

  Future<List<MediaItem>> _loadHome(Map<String, dynamic>? options) async {
    final shelves = await _container.read(sortedShelvesProvider.future);
    final libShelves = shelves.whereType<LibraryItemsShelf>();

    final seen = <String>{};
    final entries = <(LibraryItem, String?)>[
      for (final shelf in libShelves)
        for (final item in shelf.entities)
          if (seen.add(item.id)) (item, shelf.identity?.label),
    ];

    final repo = await _itemRepository();
    final helper = _container.read(coverHelperProvider);

    return Future.wait(
      _page(entries, options).map(
        (e) => e.$1.toAndroidAutoMediaItem(
          repo: repo,
          helper: helper,
          extras: {_groupKey: e.$2},
        ),
      ),
    );
  }

  Future<List<MediaItem>> _loadLibrary(Map<String, dynamic>? options) async {
    final libraryId = _container.read(currentLibraryProvider)?.id;
    if (libraryId == null) return [];

    final user = await _container.read(authenticatedUserProvider.future);
    final params = _container.read(
      libraryFiltersProvider(.library).select((s) => s.toItemParams()),
    );
    final items = await _container
        .read(libraryRepositoryProvider(user))
        .getAllItems(libraryId, params);

    return _fromLibraryItems(items, options);
  }

  Future<List<MediaItem>> _loadDownloads(Map<String, dynamic>? options) async {
    final downloads = await _container.read(downloadsStoreProvider).getAll();

    final itemIds = {
      for (final d in downloads.values)
        if (d.isComplete) d.libraryItemId,
    };

    final store = _container.read(downloadedItemsStoreProvider);
    final stored = await Future.wait(itemIds.map(store.get));
    final items = stored.nonNulls.toList();

    final helper = _container.read(coverHelperProvider);
    return await Future.wait(
      _page(items, options).map(
        (item) => item.toAndroidAutoMediaItem(
          repo: null,
          helper: helper,
          fromDownloads: true,
        ),
      ),
    );
  }

  Future<List<MediaItem>> _loadItemChildren(
    String itemId,
    bool fromDownloads,
    Map<String, dynamic>? options,
  ) async {
    final item = fromDownloads
        ? await _container.read(downloadedItemsStoreProvider).get(itemId)
        : await _container.read(itemDetailProvider(itemId).future);
    if (item == null) return [];

    final helper = _container.read(coverHelperProvider);
    final repo = fromDownloads ? null : await _itemRepository();

    if (item.isBook) {
      return Future.wait(
        _page(
          [item],
          options,
        ).map((i) => i.toAndroidAutoMediaItem(repo: repo, helper: helper)),
      );
    }

    var episodes = item.episodes;
    if (fromDownloads) {
      final downloads = await _container.read(downloadsStoreProvider).getAll();
      final ids = {
        for (final d in downloads.values)
          if (d.libraryItemId == itemId && d.isComplete) d.episodeId,
      };
      episodes = episodes.where((e) => ids.contains(e.id)).toList();
    }

    return Future.wait(
      _page(episodes, options).map(
        (e) => e.toAndroidAutoMediaItem(
          itemId: itemId,
          podcastTitle: item.title,
          repo: repo,
          helper: helper,
        ),
      ),
    );
  }

  Future<ItemRepository> _itemRepository() async {
    final user = await _container.read(authenticatedUserProvider.future);
    return _container.read(itemRepositoryProvider(user));
  }

  List<T> _page<T>(List<T> items, Map<String, dynamic>? options) =>
      applyAndroidAutoPaging(items, androidAutoPagingFromOptions(options));

  Future<List<MediaItem>> _fromLibraryItems(
    List<LibraryItem> items,
    Map<String, dynamic>? options,
  ) async {
    final repo = await _itemRepository();
    final helper = _container.read(coverHelperProvider);
    return Future.wait(
      _page(
        items,
        options,
      ).map((item) => item.toAndroidAutoMediaItem(repo: repo, helper: helper)),
    );
  }

  Future<List<MediaItem>> _guard(
    String action,
    Future<List<MediaItem>> Function() body,
  ) async {
    try {
      return await body();
    } catch (e, st) {
      _log(action, e, st);
      return const [];
    }
  }

  void _log(String action, Object e, StackTrace st) {
    LogService.log(
      'Android Auto failed to $action: $e',
      level: .error,
      source: 'AndroidAutoBrowser',
      originalError: e,
      stackTrace: st,
    );
  }
}
