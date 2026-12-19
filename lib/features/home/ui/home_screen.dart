import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/app/providers/user_provider.dart';
import 'package:storii/features/author/ui/author_card.dart';
import 'package:storii/features/author/ui/author_list_tile.dart';
import 'package:storii/features/home/logic/shelves_provider.dart';
import 'package:storii/features/library/ui/collapsible_section.dart';
import 'package:storii/features/library/ui/library_item_card.dart';
import 'package:storii/features/library/ui/library_item_list_tile.dart';
import 'package:storii/features/series/ui/series_card.dart';
import 'package:storii/features/series/ui/series_list_tile.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:storii/shared/widgets/app_buttons.dart';
import 'package:storii/shared/widgets/common_app_bar.dart';
import 'package:storii/shared/widgets/empty_state.dart';
import 'package:storii/shared/widgets/error_retry.dart';
import 'package:storii/shared/widgets/scrollable_widget.dart';
import 'package:storii/shared/widgets/skeleton.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    ref
        .read(scrollControllersProvider.notifier)
        .register(.home, _scrollController);
  }

  @override
  void dispose() {
    ref.read(scrollControllersProvider.notifier).unregister(.home);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shelvesAsync = ref.watch(sortedShelvesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CommonAppBar(showLoading: shelvesAsync.isLoading),
      body: RefreshIndicator(
        onRefresh: () async {
          ref
            ..invalidate(rawShelvesProvider)
            ..invalidate(serverUserProvider);
        },
        child: shelvesAsync.when(
          skipLoadingOnReload: true,
          data: (shelves) {
            if (shelves.isEmpty) {
              final library = ref.watch(currentLibraryProvider)?.name;
              return EmptyState(
                subtitle: library == null ? null : l10n.libraryIsEmpty(library),
                action: AppFilledButton(
                  text: l10n.refresh,
                  onPressed: () {
                    ref.invalidate(rawShelvesProvider);
                  },
                ),
              );
            }
            final imageSize = ref.watch(imageMaxSizeProvider);
            final seriesCardSize = ref.watch(stackedImagesCardMaxWidthProvider);

            return ListView.separated(
              controller: _scrollController,
              padding: const .only(top: 8, bottom: 16),
              itemCount: shelves.length,
              separatorBuilder: (_, _) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final shelf = shelves[index];
                final showPlay =
                    shelf.identity == .continueListening ||
                    shelf.identity == .listenAgain ||
                    shelf.identity == .continueSeries ||
                    shelf.id == 'offline_downloads';

                final isListView = switch (shelf) {
                  LibraryItemsShelf() =>
                    ref.watch(libraryDisplayModeProvider) == .listView,
                  AuthorShelf() =>
                    ref.watch(authorDisplayModeProvider) == .listView,
                  SeriesShelf() =>
                    ref.watch(seriesDisplayModeProvider) == .listView,
                };
                if (isListView) {
                  return CollapsibleSection(
                    title: Text(
                      shelf.localizedLabel,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    child: Column(
                      children: shelf.entities.map((entity) {
                        return switch (shelf) {
                          LibraryItemsShelf() => LibraryItemListTile(
                            entity as LibraryItem,
                            showPlay: showPlay,
                            fromContinueListening:
                                shelf.identity == .continueListening,
                            fromContinueSeries:
                                shelf.identity == .continueSeries,
                          ),
                          AuthorShelf() => AuthorListTile(entity as Author),
                          SeriesShelf() => SeriesListTile(entity as Series),
                        };
                      }).toList(),
                    ),
                  );
                }

                final (
                  double maxWidth,
                  Widget Function(dynamic) buildCard,
                ) = switch (shelf) {
                  LibraryItemsShelf() => (
                    imageSize,
                    (entity) => LibraryItemCard(
                      entity,
                      showPlay: showPlay,
                      fromContinueListening:
                          shelf.identity == .continueListening,
                      fromContinueSeries: shelf.identity == .continueSeries,
                    ),
                  ),
                  AuthorShelf() => (imageSize, (entity) => AuthorCard(entity)),
                  SeriesShelf() => (
                    seriesCardSize,
                    (entity) => SeriesCard(entity),
                  ),
                };

                return Column(
                  mainAxisSize: .min,
                  crossAxisAlignment: .start,
                  children: [
                    Padding(
                      padding: const .symmetric(horizontal: 16),
                      child: Text(
                        shelf.localizedLabel,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: .horizontal,
                      padding: const .symmetric(horizontal: 8),
                      child: Row(
                        crossAxisAlignment: .start,
                        children: [
                          ...shelf.entities.map(
                            (entity) => Container(
                              width: maxWidth,
                              margin: const .symmetric(horizontal: 8),
                              child: buildCard(entity),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            );
          },
          loading: () => const HomeShelvesSkeleton(),
          error: (e, _) => ScrollableWidget(
            child: ErrorRetryWidget(
              e.toString(),
              onRetry: () => ref.invalidate(rawShelvesProvider),
            ),
          ),
        ),
      ),
    );
  }
}
