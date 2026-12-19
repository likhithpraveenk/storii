import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/author/logic/authors_list_provider.dart';
import 'package:storii/features/author/ui/author_card.dart';
import 'package:storii/features/author/ui/author_list_tile.dart';
import 'package:storii/features/library/logic/grid_height_provider.dart';
import 'package:storii/shared/widgets/app_scrollbar.dart';
import 'package:storii/shared/widgets/common_app_bar.dart';
import 'package:storii/shared/widgets/empty_state.dart';
import 'package:storii/shared/widgets/error_retry.dart';
import 'package:storii/shared/widgets/screen_options.dart';
import 'package:storii/shared/widgets/scrollable_widget.dart';
import 'package:storii/shared/widgets/skeleton.dart';

class AuthorListScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AuthorListScreenState();
}

class _AuthorListScreenState extends ConsumerState<AuthorListScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    ref
        .read(scrollControllersProvider.notifier)
        .register(.authors, _scrollController);
  }

  @override
  void dispose() {
    ref.read(scrollControllersProvider.notifier).unregister(.authors);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authorsAsync = ref.watch(authorsListProvider);
    final isListView = ref.watch(authorDisplayModeProvider) == .listView;

    return Scaffold(
      appBar: CommonAppBar(
        title: Text(
          l10n.authors,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [ScreenOptionsButton(.authors)],
        showLoading: authorsAsync.isLoading,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(authorsListProvider);
        },
        child: authorsAsync.when(
          skipLoadingOnReload: true,
          data: (authors) {
            if (authors.isEmpty) {
              return const ScrollableWidget(child: Center(child: EmptyState()));
            }

            return SafeArea(
              child: AppScrollbar(
                controller: _scrollController,
                child: isListView
                    ? AuthorsListView(
                        scrollController: _scrollController,
                        authors: authors,
                      )
                    : AuthorsGridView(
                        scrollController: _scrollController,
                        authors: authors,
                      ),
              ),
            );
          },
          loading: () => isListView
              ? const ItemsListSkeleton(showSubtitle: false)
              : const AuthorsGridSkeleton(),
          error: (e, _) => ScrollableWidget(
            child: ErrorRetryWidget(
              e.toString(),
              onRetry: () => ref.invalidate(authorsListProvider),
            ),
          ),
        ),
      ),
    );
  }
}

class AuthorsListView extends StatelessWidget {
  const new({super.key, this.scrollController, required this.authors});

  final ScrollController? scrollController;
  final List<Author> authors;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      key: const ValueKey('author_list_view'),
      physics: const AlwaysScrollableScrollPhysics(),
      controller: scrollController,
      itemCount: authors.length,
      itemBuilder: (context, index) {
        return AuthorListTile(key: ValueKey(authors[index].id), authors[index]);
      },
    );
  }
}

class AuthorsGridView extends ConsumerWidget {
  const new({super.key, this.scrollController, required this.authors});

  final ScrollController? scrollController;
  final List<Author> authors;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final height = ref.watch(authorsGridHeightProvider);
    final cardWidth = ref.watch(imageMaxSizeProvider);

    return GridView.builder(
      key: const ValueKey('author_grid_view'),
      physics: const AlwaysScrollableScrollPhysics(),
      controller: scrollController,
      itemCount: authors.length,
      padding: const .symmetric(horizontal: 16, vertical: 16),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: cardWidth,
        mainAxisExtent: height,
        crossAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return AuthorCard(key: ValueKey(authors[index].id), authors[index]);
      },
    );
  }
}
