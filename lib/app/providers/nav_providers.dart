import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/app/config/nav_targets.dart';
import 'package:storii/app/providers/settings_provider.dart';

part 'nav_providers.g.dart';

@riverpod
List<NavTarget> effectiveNavTargets(Ref ref) {
  final userTargets = ref.watch(navTargetsProvider);
  final library = ref.watch(currentLibraryProvider);

  if (library?.mediaType == .podcast) {
    return userTargets
        .where((t) => t != .series && t != .authors && t != .collections)
        .toList();
  } else {
    return userTargets.where((t) => t != .latest).toList();
  }
}

@riverpod
List<NavTarget> remainingNavTargets(Ref ref) {
  final effective = ref.watch(effectiveNavTargetsProvider);
  final library = ref.watch(currentLibraryProvider);
  final hidden = ref.watch(hiddenNavTargetsProvider);

  final remaining = NavTarget.values
      .where((t) => !effective.contains(t) && !hidden.contains(t))
      .toList();

  if (library?.mediaType == .podcast) {
    return remaining
        .where((t) => t != .series && t != .authors && t != .collections)
        .toList();
  } else {
    return remaining.where((t) => t != .latest).toList();
  }
}

@riverpod
String startupRoute(Ref ref) {
  final startup = ref.watch(startupNavProvider);
  final effective = ref.watch(effectiveNavTargetsProvider);
  final target = effective.contains(startup) ? startup : NavTarget.home;
  return target.item.route.path;
}

@Riverpod(keepAlive: true)
class ScrollControllersNotifier extends _$ScrollControllersNotifier {
  @override
  Map<NavTarget, ScrollController> build() => {};

  void register(NavTarget target, ScrollController controller) {
    Future.microtask(() => state = {...state, target: controller});
  }

  void unregister(NavTarget target) {
    Future.microtask(() => state = Map.of(state)..remove(target));
  }
}
