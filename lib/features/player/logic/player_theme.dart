import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/library/logic/cover_url_provider.dart';
import 'package:storii/features/player/logic/dominant_color.dart';
import 'package:storii/features/player/logic/session_notifier.dart';

part 'player_theme.g.dart';

@riverpod
Color? playerDominantColor(Ref ref) {
  final backgroundTheme = ref.watch(playerBackgroundThemeProvider);
  if (backgroundTheme == .none) return null;

  final itemId = ref.watch(sessionProvider.select((s) => s?.libraryItemId));
  if (itemId == null) return null;

  final coverUrl = ref.watch(coverUrlProvider(itemId, type: .item));
  if (coverUrl == null) return null;

  return ref.watch(dominantColorProvider(coverUrl)).value;
}

@riverpod
ThemeData? playerTheme(Ref ref, Brightness brightness) {
  final dominant = ref.watch(playerDominantColorProvider);
  if (dominant == null) return null;

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: dominant,
      brightness: brightness,
    ),
  );
}

@riverpod
bool playerThemeActive(Ref ref) {
  return ref.watch(playerDominantColorProvider) != null;
}
