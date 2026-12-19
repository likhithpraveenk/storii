import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/providers/nav_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';

class NavBar extends ConsumerWidget {
  const new({
    required this.currentIndex,
    required this.onTap,
    this.onSameIndexTap,
    super.key,
  });

  final int currentIndex;
  final void Function(int) onTap;
  final void Function(int)? onSameIndexTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final targets = ref.watch(effectiveNavTargetsProvider);
    final scheme = Theme.of(context).colorScheme;
    final labelBehavior = ref.watch(navLabelBehaviorProvider);

    return MediaQuery.removePadding(
      context: context,
      removeBottom: true,
      child: NavigationBar(
        selectedIndex: currentIndex,
        backgroundColor: scheme.surface,
        labelBehavior: labelBehavior,
        onDestinationSelected: (index) {
          if (index == currentIndex) {
            onSameIndexTap?.call(index);
            return;
          }
          onTap(index);
        },
        destinations: [
          for (final target in targets)
            NavigationDestination(
              icon: Icon(target.item.icon),
              label: target.label,
              tooltip: target.label,
              selectedIcon: Icon(target.item.selectedIcon),
            ),
        ],
      ),
    );
  }
}
