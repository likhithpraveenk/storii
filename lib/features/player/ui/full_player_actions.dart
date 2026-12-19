import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/api/abs/abs_api.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/models/enums.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/equalizer/ui/equalizer_sheet.dart';
import 'package:storii/features/player/logic/player_theme.dart';
import 'package:storii/features/player/logic/session_extensions.dart';
import 'package:storii/features/player/logic/session_notifier.dart';
import 'package:storii/features/player/ui/bookmarks_sheet.dart';
import 'package:storii/features/player/ui/chapters_button.dart';
import 'package:storii/features/player/ui/history_button.dart';
import 'package:storii/features/player/ui/more_actions_sheet.dart';
import 'package:storii/features/player/ui/queue_sheet.dart';
import 'package:storii/features/player/ui/sleep_button.dart';
import 'package:storii/features/player/ui/speed_button.dart';
import 'package:storii/features/player/ui/volume_button.dart';

extension WidgetX on FullPlayerActions {
  Widget? widget(
    BuildContext context,
    PlaybackSession session, {
    bool inOverflow = false,
  }) => switch (this) {
    .history => HistoryButton(
      itemId: session.libraryItemId,
      episodeId: session.episodeId,
      inOverflow: inOverflow,
    ),
    .chapters => ChaptersActionButton(session: session, inOverflow: inOverflow),
    .sleep => SleepButton(inOverflow: inOverflow),
    .speed => SpeedButton(inOverflow: inOverflow),
    .volume => VolumeButton(inOverflow: inOverflow),
    .bookmarks => BookmarkButton(
      itemId: session.libraryItemId,
      isPodcast: session.isPodcastEpisode,
      inOverflow: inOverflow,
    ),
    .equalizer => EqualizerButton(inOverflow: inOverflow),
    .queue => QueueButton(inOverflow: inOverflow),
  };
}

class FullPlayerActionsWidget extends ConsumerWidget {
  const new(this.session, {super.key});

  final PlaybackSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pinned = ref.watch(pinnedPlayerActionsProvider);
    final pinnedSet = pinned.toSet();
    final remaining = FullPlayerActions.values
        .where((action) => !pinnedSet.contains(action))
        .toList();

    return Row(
      mainAxisAlignment: .spaceAround,
      children: [
        ...pinned.map((a) => a.widget(context, session)).whereType<Widget>(),
        IconButton(
          tooltip: l10n.more,
          onPressed: () {
            showModalBottomSheet(
              context: context,
              shape: const RoundedRectangleBorder(
                borderRadius: .vertical(top: .circular(kRadiusXl)),
              ),
              useSafeArea: true,
              isScrollControlled: true,
              builder: (context) =>
                  MoreActionsSheet(remaining: remaining, session: session),
            );
          },
          icon: const Icon(Icons.more_horiz),
        ),
      ],
    );
  }
}

class FullPlayerActionsBig extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final session = ref.watch(sessionProvider);
    if (session == null) return const SizedBox.shrink();

    final all = FullPlayerActions.values.toList();
    final isNone = !ref.watch(playerThemeActiveProvider);

    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: .circular(kRadius)),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: .vertical(top: .circular(kRadiusXl)),
            ),
            isScrollControlled: true,
            useSafeArea: true,
            builder: (context) => MoreActionsSheet(
              remaining: all,
              session: session,
              inBigLayout: true,
            ),
          );
        },
        child: Icon(
          Icons.more_horiz,
          size: 40,
          color: isNone ? scheme.onSurface : scheme.onPrimaryContainer,
        ),
      ),
    );
  }
}
