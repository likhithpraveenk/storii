import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/library/logic/library_items_provider.dart';
import 'package:storii/features/library/ui/items_grid_view.dart';
import 'package:storii/features/library/ui/items_list_view.dart';
import 'package:storii/shared/widgets/app_scrollbar.dart';
import 'package:storii/shared/widgets/common_app_bar.dart';
import 'package:storii/shared/widgets/empty_state.dart';
import 'package:storii/shared/widgets/error_retry.dart';
import 'package:storii/shared/widgets/screen_options.dart';
import 'package:storii/shared/widgets/scrollable_widget.dart';
import 'package:storii/shared/widgets/skeleton.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    ref
        .read(scrollControllersProvider.notifier)
        .register(.library, _scrollController);
  }

  @override
  void dispose() {
    ref.read(scrollControllersProvider.notifier).unregister(.library);
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 300) {
      ref.read(libraryItemsProvider.notifier).fetchNextPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(libraryItemsProvider);
    final isListView = ref.watch(libraryDisplayModeProvider) == .listView;

    return Scaffold(
      appBar: CommonAppBar(
        actions: const [ScreenOptionsButton(.library)],
        showLoading: itemsAsync.isLoading,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(libraryItemsProvider);
        },
        child: itemsAsync.when(
          skipLoadingOnReload: true,
          data: (paginated) {
            final items = paginated.items;
            if (items.isEmpty) {
              return const ScrollableWidget(child: Center(child: EmptyState()));
            }

            return SafeArea(
              child: AppScrollbar(
                controller: _scrollController,
                child: isListView
                    ? ItemsListView(
                        items,
                        scrollController: _scrollController,
                        hasMore: paginated.hasMore,
                        key: const ValueKey('items_list_view'),
                      )
                    : ItemsGridView(
                        items,
                        scrollController: _scrollController,
                        hasMore: paginated.hasMore,
                        key: const ValueKey('items_grid_view'),
                      ),
              ),
            );
          },
          loading: () => isListView
              ? const ItemsListSkeleton()
              : const ItemsGridSkeleton(),
          error: (e, _) => ScrollableWidget(
            child: ErrorRetryWidget(
              e.toString(),
              onRetry: () => ref.invalidate(libraryItemsProvider),
            ),
          ),
        ),
      ),
    );
  }
}
