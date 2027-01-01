import 'dart:async';
import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/app/security/custom_http_overrides.dart';
import 'package:storii/features/android_auto/logic/android_auto_browser.dart';
import 'package:storii/features/android_auto/logic/android_auto_playback.dart';
import 'package:storii/features/android_auto/logic/android_auto_providers.dart';
import 'package:storii/features/downloads/logic/downloads_notification_service.dart';
import 'package:storii/features/player/logic/audio_handler.dart';
import 'package:storii/features/player/logic/audio_providers.dart';
import 'package:storii/features/player/logic/just_audio_player.dart';
import 'package:storii/features/player/logic/queue_providers.dart';
import 'package:storii/l10n/gen/l10n.dart';

late final AppLinks appLinks;

final appStarted = Completer<void>();
late AppLocalizations l10n;

Future<void> setupGlobals({Locale? locale}) async {
  appLinks = AppLinks();

  // init localizations
  final Locale supported =
      locale != null && AppLocalizations.supportedLocales.contains(locale)
      ? locale
      : const Locale('en');
  l10n = await AppLocalizations.delegate.load(supported);
}

Future<void> setupLicenses() async {
  LicenseRegistry.addLicense(() async* {
    final ofl = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks([DefaultUserSettings.fontFamily], ofl);
  });

  LicenseRegistry.addLicense(() async* {
    final gplV3 = await rootBundle.loadString('LICENSE.txt');
    yield LicenseEntryWithLineBreaks(['storii'], gplV3);
  });
}

Future<ProviderContainer> setupProviders() async {
  final observers = <ProviderObserver>[];
  final overrides = <Override>[];

  if (kDebugMode) {
    //! uncomment for riverpod logs
    // observers.add(const ProviderLogger());
  }

  final container = ProviderContainer(
    retry: (retryCount, error) {
      if (retryCount > 2) return null;
      return Duration(milliseconds: retryCount * 200);
    },
    observers: observers,
    overrides: overrides,
  );

  HttpOverrides.global = CustomHttpOverrides(
    shouldTrust: () => container.read(trustAllCertificatesProvider),
  );

  LogService.init(container);
  audioHandler = await setupAudioService(container);

  return container;
}

Future<void> setupDownloadServices(ProviderContainer container) async {
  await container.read(downloadsNotificationsProvider).init();
}

Future<AppAudioHandler> setupAudioService(ProviderContainer container) async {
  final autoBrowser = AndroidAutoBrowser(container);
  final autoPlayback = AndroidAutoPlayback(container);
  return await AudioService.init(
    builder: () => AppAudioHandler(
      player: container.read(justAudioPlayerProvider),
      speed: container.read(speedProvider),
      getSkipForward: () => container.read(skipForwardProvider),
      getSkipBackward: () => container.read(skipBackwardProvider),
      canSeekInOsNotification: () =>
          container.read(osNotificationCanSeekProvider),
      canSkipInOsNotification: () =>
          container.read(osNotificationCanSkipProvider),
      canSkipChapterInOsNotification: () =>
          container.read(osNotificationCanSkipChapterProvider),
      canStopInOsNotification: () =>
          container.read(osNotificationCanStopProvider),
      canSpeedInOsNotification: () =>
          container.read(osNotificationCanSpeedProvider),
      getInterruptionSkipBackward: () =>
          container.read(interruptionSkipBackwardProvider),
      getInterruptionLongSkipBackward: () =>
          container.read(interruptionLongSkipBackwardProvider),
      getInterruptionLongSkipThreshold: () =>
          container.read(interruptionLongSkipThresholdProvider),
      hardwareClickToSkipChapters: () =>
          container.read(hardwareClickToSkipChaptersProvider),
      loadChildren: autoBrowser.loadChildren,
      playItem: autoPlayback.playItem,
      searchFn: autoBrowser.search,
      restoreLastPlayed: () async {
        await appStarted.future;
        await container.read(queueProvider.notifier).playLastPlayed();
      },
    ),
    config: AudioServiceConfig(
      androidNotificationChannelId: 'com.likhithpraveenk.storii.playback',
      androidNotificationChannelName: l10n.playback,
      androidNotificationIcon: 'drawable/ic_notification',
      fastForwardInterval: container.read(skipForwardProvider),
      rewindInterval: container.read(skipBackwardProvider),
      androidStopForegroundOnPause: false,
      preloadArtwork: true,
      androidBrowsableRootExtras: {
        AndroidContentStyle.supportedKey: true,
        AndroidContentStyle.playableHintKey: container.read(
          androidAutoContentStyleProvider,
        ),
        AndroidContentStyle.browsableHintKey:
            AndroidContentStyle.listItemHintValue,
        'android.media.browse.SEARCH_SUPPORTED': true,
      },
    ),
  );
}
