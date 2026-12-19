import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/nav_targets.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/library/logic/grid_height_provider.dart';
import 'package:storii/features/playlists/logic/playlist_providers.dart';
import 'package:storii/shared/widgets/app_scrollbar.dart';
import 'package:storii/shared/widgets/common_app_bar.dart';
import 'package:storii/shared/widgets/empty_state.dart';
import 'package:storii/shared/widgets/error_retry.dart';
import 'package:storii/shared/widgets/scrollable_widget.dart';
import 'package:storii/shared/widgets/skeleton.dart';
import 'package:storii/shared/widgets/stacked_images_card.dart';

class PlaylistsScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<PlaylistsScreen> createState() => _PlaylistsScreenState();
}

class _PlaylistsScreenState extends ConsumerState<PlaylistsScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    ref
        .read(scrollControllersProvider.notifier)
        .register(.playlists, _scrollController);
  }

  @override
  void dispose() {
    ref.read(scrollControllersProvider.notifier).unregister(.playlists);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playlistsAsync = ref.watch(playlistsProvider);
    final inBottomNav = ref
        .watch(effectiveNavTargetsProvider)
        .contains(NavTarget.playlists);

    return Scaffold(
      appBar: CommonAppBar(
        title: inBottomNav
            ? null
            : Text(
                l10n.playlists,
                style: Theme.of(context).textTheme.titleLarge,
              ),
        showLoading: playlistsAsync.isLoading,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(playlistsProvider);
        },
        child: playlistsAsync.when(
          skipLoadingOnReload: true,
          data: (playlists) {
            if (playlists.isEmpty) {
              return const ScrollableWidget(child: Center(child: EmptyState()));
            }

            final height = ref.watch(collectionsGridHeightProvider);
            final cardWidth = ref.watch(stackedImagesCardMaxWidthProvider);

            return SafeArea(
              child: AppScrollbar(
                controller: _scrollController,
                child: GridView.builder(
                  key: const ValueKey('playlists_grid_view'),
                  physics: const AlwaysScrollableScrollPhysics(),
                  controller: _scrollController,
                  itemCount: playlists.length,
                  padding: const .symmetric(horizontal: 16, vertical: 16),
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: cardWidth,
                    mainAxisExtent: height,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemBuilder: (context, index) {
                    final playlist = playlists[index];
                    final itemIds = playlist.items
                        .map((i) => i.libraryItemId)
                        .toList();
                    return StackedImagesCard(
                      key: ValueKey(playlist.id),
                      itemIds: itemIds,
                      title: playlist.name,
                      onTap: () => context.push(
                        AppRoute.playlistDetail.withId(playlist.id),
                      ),
                    );
                  },
                ),
              ),
            );
          },
          loading: () => const CollectionGridSkeleton(),
          error: (e, _) => ScrollableWidget(
            child: ErrorRetryWidget(
              e.toString(),
              onRetry: () => ref.invalidate(playlistsProvider),
            ),
          ),
        ),
      ),
    );
  }
}
