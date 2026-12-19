import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/downloads/logic/downloads_provider.dart';
import 'package:storii/features/downloads/ui/download_sort_sheet.dart';
import 'package:storii/features/downloads/ui/download_tile.dart';
import 'package:storii/features/library/ui/items_grid_view.dart';
import 'package:storii/features/library/ui/items_list_view.dart';
import 'package:storii/shared/widgets/app_bottom_sheet.dart';
import 'package:storii/shared/widgets/empty_state.dart';

class DownloadsScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends ConsumerState<DownloadsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    ref
        .read(scrollControllersProvider.notifier)
        .register(.downloads, _scrollController);
  }

  @override
  void dispose() {
    ref.read(scrollControllersProvider.notifier).unregister(.downloads);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = ref.watch(downloadedItemsProvider).value ?? [];
    final isListView = ref.watch(
      libraryDisplayModeProvider.select((s) => s == .listView),
    );
    final isSearching = ref.watch(downloadSearchOpenProvider);

    return Scaffold(
      appBar: AppBar(
        title: isSearching
            ? const _DownloadSearchField()
            : Text(l10n.downloads, style: theme.textTheme.titleLarge),
        titleSpacing: isSearching ? 0 : theme.appBarTheme.titleSpacing,
        actions: [
          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            tooltip: isSearching ? l10n.cancel : l10n.search,
            onPressed: () {
              ref.read(downloadSearchOpenProvider.notifier).toggle();
              ref.read(downloadSearchQueryProvider.notifier).set('');
            },
          ),
          IconButton(
            icon: const Icon(Icons.sort),
            tooltip: l10n.sort,
            onPressed: () => AppBottomSheet.show(
              context,
              title: l10n.sort,
              body: const DownloadSortSheet(),
            ),
          ),
        ],
      ),
      body: isListView
          ? ItemsListView(
              items,
              scrollController: _scrollController,
              showPlay: true,
            )
          : ItemsGridView(
              items,
              scrollController: _scrollController,
              showPlay: true,
            ),
    );
  }
}

class _DownloadSearchField extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Material(
      type: .transparency,
      child: Padding(
        padding: const .only(left: 16, right: 4),
        child: TextField(
          autofocus: true,
          onChanged: ref.read(downloadSearchQueryProvider.notifier).set,
          decoration: InputDecoration(
            hint: Text(
              l10n.search,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            border: .none,
          ),
        ),
      ),
    );
  }
}

class ActiveDownloadsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final items = ref.watch(activeDownloadsProvider).value ?? [];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.downloads, style: theme.textTheme.titleLarge),
      ),
      body: items.isEmpty
          ? const EmptyState()
          : ListView.builder(
              padding: const .only(bottom: 16, top: 4),
              itemCount: items.length,
              itemBuilder: (context, index) => DownloadTile(item: items[index]),
            ),
    );
  }
}
