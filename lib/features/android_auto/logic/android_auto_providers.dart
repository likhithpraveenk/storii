import 'package:audio_service/audio_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/android_auto/models/android_auto_media_id.dart';
import 'package:storii/features/library/logic/active_library_provider.dart';

part 'android_auto_providers.g.dart';

@riverpod
int androidAutoContentStyle(Ref ref) {
  final isListView = ref.read(
    libraryDisplayModeProvider.select((s) => s == .listView),
  );
  return isListView
      ? AndroidContentStyle.listItemHintValue
      : AndroidContentStyle.gridItemHintValue;
}

@Riverpod(keepAlive: true)
Future<List<AndroidAutoNode>> androidAutoTopLevelNodes(Ref ref) async {
  String? libraryName;
  try {
    final current = await ref
        .watch(activeLibraryDetailsProvider.future)
        .timeout(const Duration(seconds: 5));
    libraryName = current.library.name;
  } catch (e, st) {
    LogService.log(
      'Android Auto failed to load active library',
      level: .error,
      source: 'AndroidAutoProviders',
      originalError: e,
      stackTrace: st,
    );
  }

  return [
    AndroidAutoNode(title: l10n.home, kind: .home),
    if (libraryName != null)
      AndroidAutoNode(title: libraryName, kind: .library),
    AndroidAutoNode(title: l10n.downloads, kind: .downloads),
  ];
}
