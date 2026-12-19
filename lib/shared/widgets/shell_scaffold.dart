import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/config/keys.dart';
import 'package:storii/app/config/nav_targets.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/downloads/logic/downloads_provider.dart';
import 'package:storii/features/player/logic/player_providers.dart';
import 'package:storii/features/player/ui/player_screen.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:storii/shared/widgets/nav_bar.dart';
import 'package:storii/shared/widgets/screen_options.dart';

class ShellScaffold extends ConsumerWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routerState = GoRouter.of(context).state;
    final path = routerState.matchedLocation;

    final navTargets = ref.watch(effectiveNavTargetsProvider);
    final target = navTargets.firstWhereOrNull(
      (t) => t.item.route.path == path,
    );

    final factor = ref.watch(playerExpandFactorProvider);
    final homePath = ref.watch(startupNavProvider).item.route.path;

    return PopScope(
      canPop: path == homePath && factor == 0,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;

        if (factor > 0) {
          return ref.read(playerModeProvider.notifier).toMini();
        }

        if (context.canPop()) {
          return context.pop();
        }

        return context.go(homePath);
      },
      child: Scaffold(
        key: shellScaffoldKey,
        bottomNavigationBar: Padding(
          padding: .only(
            bottom: MediaQuery.paddingOf(context).bottom * (1.0 - factor),
          ),
          child: Column(
            mainAxisSize: .min,
            children: [
              const PlayerScreen(),
              _ShellBottomBar(
                target: target,
                navTargets: navTargets,
                factor: factor,
                navigationShell: navigationShell,
              ),
            ],
          ),
        ),
        body: navigationShell,
      ),
    );
  }
}

final lastNavIndexProvider = StateProvider<int>(
  (ref) => 0,
  name: 'lastNavIndexProvider',
);

class _ShellBottomBar extends ConsumerWidget {
  const new({
    required this.target,
    required this.navTargets,
    required this.factor,
    required this.navigationShell,
  });

  final NavTarget? target;
  final List<NavTarget> navTargets;
  final double factor;
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (factor >= 0.4) return const SizedBox.shrink();
    final showNavAlways = ref.watch(showNavbarAlwaysProvider);

    if (target != null) {
      final index = navTargets.indexOf(target!);
      Future.microtask(
        () => ref.read(lastNavIndexProvider.notifier).state = index,
      );
    }
    final displayIndex = ref.watch(lastNavIndexProvider);

    final hideNav = target == null && !showNavAlways;
    final factorVisibility = (1.0 - (factor / 0.3)).clamp(0.0, 1.0);
    final targetHeightFactor = hideNav ? 0.0 : factorVisibility;

    return AnimatedAlign(
      alignment: .topCenter,
      heightFactor: targetHeightFactor,
      duration: (factor > 0) ? Duration.zero : kDurationMd,
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: hideNav ? 0.0 : 1.0,
        duration: kDurationSm,
        child: RepaintBoundary(
          child: NavBar(
            currentIndex: displayIndex,
            onTap: (i) {
              final index = i < navTargets.length ? i : 0;
              final branchIndex = navTargets[index].shellIndex;
              navigationShell.goBranch(
                branchIndex,
                initialLocation: branchIndex == navigationShell.currentIndex,
              );
            },
            onSameIndexTap: (i) {
              final index = i < navTargets.length ? i : 0;
              final target = navTargets[index];
              final branchIndex = target.shellIndex;
              final currentPath = GoRouter.of(context).state.matchedLocation;

              if (currentPath != target.item.route.path) {
                navigationShell.goBranch(branchIndex, initialLocation: true);
                return;
              }

              final controller = ref.read(scrollControllersProvider)[target];
              if (controller != null &&
                  controller.hasClients &&
                  controller.offset > 0) {
                controller.animateTo(
                  0,
                  duration: kDurationMd,
                  curve: kCurveDecelerate,
                );
                return;
              }

              return _handleSecondaryAction(context, ref, target);
            },
          ),
        ),
      ),
    );
  }

  void _handleSecondaryAction(
    BuildContext context,
    WidgetRef ref,
    NavTarget target,
  ) {
    return switch (target) {
      .home ||
      .latest ||
      .collections ||
      .playlists => context.push(AppRoute.search.path),
      .library => showScreenOptionsSheet(context, .library),
      .series => showScreenOptionsSheet(context, .series),
      .authors => showScreenOptionsSheet(context, .authors),
      .downloads => ref.read(downloadSearchOpenProvider.notifier).toggle(),
      .more => context.push(AppRoute.settings.path),
    };
  }
}
