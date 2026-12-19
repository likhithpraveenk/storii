// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSettings _$UserSettingsFromJson(
  Map<String, dynamic> json,
) => _UserSettings(
  userId: json['userId'] as String,
  currentLibrary: json['currentLibrary'] == null
      ? DefaultUserSettings.currentLibrary
      : Library.fromJson(json['currentLibrary'] as Map<String, dynamic>),
  navTargets:
      (json['navTargets'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$NavTargetEnumMap, e))
          .toList() ??
      DefaultUserSettings.navTargets,
  hiddenNavTargets:
      (json['hiddenNavTargets'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$NavTargetEnumMap, e))
          .toList() ??
      DefaultUserSettings.hiddenNavTargets,
  libraryDisplayMode:
      $enumDecodeNullable(_$DisplayModeEnumMap, json['libraryDisplayMode']) ??
      DefaultUserSettings.libraryDisplayMode,
  collapseSeries:
      json['collapseSeries'] as bool? ?? DefaultUserSettings.collapseSeries,
  seriesDisplayMode:
      $enumDecodeNullable(_$DisplayModeEnumMap, json['seriesDisplayMode']) ??
      DefaultUserSettings.seriesDisplayMode,
  authorDisplayMode:
      $enumDecodeNullable(_$DisplayModeEnumMap, json['authorDisplayMode']) ??
      DefaultUserSettings.authorDisplayMode,
  startupNav:
      $enumDecodeNullable(_$NavTargetEnumMap, json['startupNav']) ??
      DefaultUserSettings.startupNav,
  navLabelBehavior:
      $enumDecodeNullable(
        _$NavigationDestinationLabelBehaviorEnumMap,
        json['navLabelBehavior'],
      ) ??
      DefaultUserSettings.navLabelBehavior,
  dateTimeFormat:
      json['dateTimeFormat'] as String? ?? DefaultUserSettings.dateTimeFormat,
  fontFamily: json['fontFamily'] as String? ?? DefaultUserSettings.fontFamily,
  fontScale:
      (json['fontScale'] as num?)?.toDouble() ?? DefaultUserSettings.fontScale,
  skipForward: json['skipForward'] == null
      ? DefaultUserSettings.skipForward
      : Duration(microseconds: (json['skipForward'] as num).toInt()),
  skipBackward: json['skipBackward'] == null
      ? DefaultUserSettings.skipBackward
      : Duration(microseconds: (json['skipBackward'] as num).toInt()),
  speed: (json['speed'] as num?)?.toDouble() ?? DefaultUserSettings.speed,
  stackedImagesVisible:
      (json['stackedImagesVisible'] as num?)?.toInt() ??
      DefaultUserSettings.stackedImagesVisible,
  historyLimit:
      (json['historyLimit'] as num?)?.toInt() ??
      DefaultUserSettings.historyLimit,
  downloadOnUnmeteredOnly:
      json['downloadOnUnmeteredOnly'] as bool? ??
      DefaultUserSettings.downloadOnUnmeteredOnly,
  showChapterPositionInHistory:
      json['showChapterPositionInHistory'] as bool? ??
      DefaultUserSettings.showChapterPositionInHistory,
  useBinaryBytes:
      json['useBinaryBytes'] as bool? ?? DefaultUserSettings.useBinaryBytes,
  minBufferDuration: json['minBufferDuration'] == null
      ? DefaultUserSettings.minBufferDuration
      : Duration(microseconds: (json['minBufferDuration'] as num).toInt()),
  marqueeSpeed:
      (json['marqueeSpeed'] as num?)?.toDouble() ??
      DefaultUserSettings.marqueeSpeed,
  rememberSort:
      json['rememberSort'] as bool? ?? DefaultUserSettings.rememberSort,
  librarySortAscending:
      json['librarySortAscending'] as bool? ??
      DefaultUserSettings.librarySortAscending,
  authorSortAscending:
      json['authorSortAscending'] as bool? ??
      DefaultUserSettings.authorSortAscending,
  seriesSortAscending:
      json['seriesSortAscending'] as bool? ??
      DefaultUserSettings.seriesSortAscending,
  downloadSortAscending:
      json['downloadSortAscending'] as bool? ??
      DefaultUserSettings.downloadSortAscending,
  audiobookSortValue:
      $enumDecodeNullable(_$AudiobookSortEnumMap, json['audiobookSortValue']) ??
      DefaultUserSettings.audiobookSortValue,
  podcastSortValue:
      $enumDecodeNullable(_$PodcastSortEnumMap, json['podcastSortValue']) ??
      DefaultUserSettings.podcastSortValue,
  authorSortValue:
      $enumDecodeNullable(_$AuthorSortEnumMap, json['authorSortValue']) ??
      DefaultUserSettings.authorSortValue,
  seriesSortValue:
      $enumDecodeNullable(_$SeriesSortEnumMap, json['seriesSortValue']) ??
      DefaultUserSettings.seriesSortValue,
  downloadSortValue:
      $enumDecodeNullable(_$DownloadSortEnumMap, json['downloadSortValue']) ??
      DefaultUserSettings.downloadSortValue,
  fadeOnSleep: json['fadeOnSleep'] as bool? ?? DefaultUserSettings.fadeOnSleep,
  fadeOnSleepDuration: json['fadeOnSleepDuration'] == null
      ? DefaultUserSettings.fadeOnSleepDuration
      : Duration(microseconds: (json['fadeOnSleepDuration'] as num).toInt()),
  fadeOnSleepMinVolume:
      (json['fadeOnSleepMinVolume'] as num?)?.toDouble() ??
      DefaultUserSettings.fadeOnSleepMinVolume,
  pinnedPlayerActions:
      (json['pinnedPlayerActions'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$FullPlayerActionsEnumMap, e))
          .toList() ??
      DefaultUserSettings.pinnedPlayerActions,
  scrollThumbVisibility:
      json['scrollThumbVisibility'] as bool? ??
      DefaultUserSettings.scrollThumbVisibility,
  scrollThumbDuration: json['scrollThumbDuration'] == null
      ? DefaultUserSettings.scrollThumbDuration
      : Duration(microseconds: (json['scrollThumbDuration'] as num).toInt()),
  scrollThumbHeight:
      (json['scrollThumbHeight'] as num?)?.toDouble() ??
      DefaultUserSettings.scrollThumbHeight,
  scrollThumbWidth:
      (json['scrollThumbWidth'] as num?)?.toDouble() ??
      DefaultUserSettings.scrollThumbWidth,
  showMiniPlayerSeekButtons:
      json['showMiniPlayerSeekButtons'] as bool? ??
      DefaultUserSettings.showMiniPlayerSeekButtons,
  playerBackgroundTheme:
      $enumDecodeNullable(
        _$PlayerBackgroundThemeEnumMap,
        json['playerBackgroundTheme'],
      ) ??
      DefaultUserSettings.playerBackgroundTheme,
  playbackControlsLayout:
      $enumDecodeNullable(
        _$PlaybackControlsLayoutEnumMap,
        json['playbackControlsLayout'],
      ) ??
      DefaultUserSettings.playbackControlsLayout,
  showChapterProgressSlider:
      json['showChapterProgressSlider'] as bool? ??
      DefaultUserSettings.showChapterProgressSlider,
  showCoverInFullPlayer:
      json['showCoverInFullPlayer'] as bool? ??
      DefaultUserSettings.showCoverInFullPlayer,
  scaleTimeBySpeed:
      json['scaleTimeBySpeed'] as bool? ?? DefaultUserSettings.scaleTimeBySpeed,
  osNotificationCanSeek:
      json['osNotificationCanSeek'] as bool? ??
      DefaultUserSettings.osNotificationCanSeek,
  osNotificationCanSkip:
      json['osNotificationCanSkip'] as bool? ??
      DefaultUserSettings.osNotificationCanSkip,
  osNotificationCanSkipChapter:
      json['osNotificationCanSkipChapter'] as bool? ??
      DefaultUserSettings.osNotificationCanSkipChapter,
  osNotificationCanStop:
      json['osNotificationCanStop'] as bool? ??
      DefaultUserSettings.osNotificationCanStop,
  osNotificationCanSpeed:
      json['osNotificationCanSpeed'] as bool? ??
      DefaultUserSettings.osNotificationCanSpeed,
  hardwareClickToSkipChapters:
      json['hardwareClickToSkipChapters'] as bool? ??
      DefaultUserSettings.hardwareClickToSkipChapters,
  interruptionSkipBackward: json['interruptionSkipBackward'] == null
      ? DefaultUserSettings.interruptionSkipBackward
      : Duration(
          microseconds: (json['interruptionSkipBackward'] as num).toInt(),
        ),
  interruptionLongSkipThreshold: json['interruptionLongSkipThreshold'] == null
      ? DefaultUserSettings.interruptionLongSkipThreshold
      : Duration(
          microseconds: (json['interruptionLongSkipThreshold'] as num).toInt(),
        ),
  interruptionLongSkipBackward: json['interruptionLongSkipBackward'] == null
      ? DefaultUserSettings.interruptionLongSkipBackward
      : Duration(
          microseconds: (json['interruptionLongSkipBackward'] as num).toInt(),
        ),
  progressEndLabel:
      $enumDecodeNullable(
        _$ProgressEndLabelEnumMap,
        json['progressEndLabel'],
      ) ??
      DefaultUserSettings.progressEndLabel,
  miniplayerSubtitleMode:
      $enumDecodeNullable(
        _$MiniplayerSubtitleModeEnumMap,
        json['miniplayerSubtitleMode'],
      ) ??
      DefaultUserSettings.miniplayerSubtitleMode,
  homeShelves:
      (json['homeShelves'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$ShelfIdentityEnumMap, e))
          .toList() ??
      DefaultUserSettings.homeShelves,
  shakeDuringSleepTimer:
      $enumDecodeNullable(
        _$ShakeDuringSleepTimerActionEnumMap,
        json['shakeDuringSleepTimer'],
      ) ??
      DefaultUserSettings.shakeDuringSleepTimer,
  shakeSleepTimerAddMinutes:
      (json['shakeSleepTimerAddMinutes'] as num?)?.toInt() ??
      DefaultUserSettings.shakeSleepTimerAddMinutes,
  shakeSensitivity:
      $enumDecodeNullable(
        _$ShakeSensitivityEnumMap,
        json['shakeSensitivity'],
      ) ??
      DefaultUserSettings.shakeSensitivity,
  useNowPlayingTheme:
      json['useNowPlayingTheme'] as bool? ??
      DefaultUserSettings.useNowPlayingTheme,
  parallelDownloads:
      (json['parallelDownloads'] as num?)?.toInt() ??
      DefaultUserSettings.parallelDownloads,
  autoDeleteListenedDownloads:
      json['autoDeleteListenedDownloads'] as bool? ??
      DefaultUserSettings.autoDeleteListenedDownloads,
  autoDeleteListenedDelay: json['autoDeleteListenedDelay'] == null
      ? DefaultUserSettings.autoDeleteListenedDelay
      : Duration(
          microseconds: (json['autoDeleteListenedDelay'] as num).toInt(),
        ),
  libraryPageSize:
      (json['libraryPageSize'] as num?)?.toInt() ??
      DefaultUserSettings.libraryPageSize,
  seriesPageSize:
      (json['seriesPageSize'] as num?)?.toInt() ??
      DefaultUserSettings.seriesPageSize,
  isSleepWindowOn:
      json['isSleepWindowOn'] as bool? ?? DefaultUserSettings.isSleepWindowOn,
  sleepWindow:
      _$recordConvertNullable(
        json['sleepWindow'],
        ($jsonValue) => (
          ($jsonValue[r'$1'] as num).toInt(),
          ($jsonValue[r'$2'] as num).toInt(),
        ),
      ) ??
      DefaultUserSettings.sleepWindow,
  sleepTimerWindowDuration: json['sleepTimerWindowDuration'] == null
      ? DefaultUserSettings.sleepTimerWindowDuration
      : Duration(
          microseconds: (json['sleepTimerWindowDuration'] as num).toInt(),
        ),
  playOnStartup:
      json['playOnStartup'] as bool? ?? DefaultUserSettings.playOnStartup,
  imageResolutionGridView:
      (json['imageResolutionGridView'] as num?)?.toInt() ??
      DefaultUserSettings.imageResolutionGridView,
  imageResolutionListView:
      (json['imageResolutionListView'] as num?)?.toInt() ??
      DefaultUserSettings.imageResolutionListView,
  imageMaxSize:
      (json['imageMaxSize'] as num?)?.toDouble() ??
      DefaultUserSettings.imageMaxSize,
  stackedImagesCardMaxWidth:
      (json['stackedImagesCardMaxWidth'] as num?)?.toDouble() ??
      DefaultUserSettings.stackedImagesCardMaxWidth,
  listViewImageSize:
      (json['listViewImageSize'] as num?)?.toDouble() ??
      DefaultUserSettings.listViewImageSize,
  showNavbarAlways:
      json['showNavbarAlways'] as bool? ?? DefaultUserSettings.showNavbarAlways,
  offlineMode: json['offlineMode'] as bool? ?? DefaultUserSettings.offlineMode,
  defaultDownloadsLocationAudiobooks:
      json['defaultDownloadsLocationAudiobooks'] as String?,
  defaultDownloadsLocationPodcasts:
      json['defaultDownloadsLocationPodcasts'] as String?,
  useWavySlider:
      json['useWavySlider'] as bool? ?? DefaultUserSettings.useWavySlider,
  isEqualizerEnabled:
      json['isEqualizerEnabled'] as bool? ??
      DefaultUserSettings.isEqualizerEnabled,
  equalizerPresetId:
      json['equalizerPresetId'] as String? ??
      DefaultUserSettings.equalizerPresetId,
  loudnessGainDb:
      (json['loudnessGainDb'] as num?)?.toDouble() ??
      DefaultUserSettings.loudnessGainDb,
);

Map<String, dynamic> _$UserSettingsToJson(
  _UserSettings instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'currentLibrary': ?instance.currentLibrary?.toJson(),
  'navTargets': instance.navTargets.map((e) => _$NavTargetEnumMap[e]!).toList(),
  'hiddenNavTargets': instance.hiddenNavTargets
      .map((e) => _$NavTargetEnumMap[e]!)
      .toList(),
  'libraryDisplayMode': _$DisplayModeEnumMap[instance.libraryDisplayMode]!,
  'collapseSeries': instance.collapseSeries,
  'seriesDisplayMode': _$DisplayModeEnumMap[instance.seriesDisplayMode]!,
  'authorDisplayMode': _$DisplayModeEnumMap[instance.authorDisplayMode]!,
  'startupNav': _$NavTargetEnumMap[instance.startupNav]!,
  'navLabelBehavior':
      _$NavigationDestinationLabelBehaviorEnumMap[instance.navLabelBehavior]!,
  'dateTimeFormat': instance.dateTimeFormat,
  'fontFamily': instance.fontFamily,
  'fontScale': instance.fontScale,
  'skipForward': instance.skipForward.inMicroseconds,
  'skipBackward': instance.skipBackward.inMicroseconds,
  'speed': instance.speed,
  'stackedImagesVisible': instance.stackedImagesVisible,
  'historyLimit': instance.historyLimit,
  'downloadOnUnmeteredOnly': instance.downloadOnUnmeteredOnly,
  'showChapterPositionInHistory': instance.showChapterPositionInHistory,
  'useBinaryBytes': instance.useBinaryBytes,
  'minBufferDuration': instance.minBufferDuration.inMicroseconds,
  'marqueeSpeed': instance.marqueeSpeed,
  'rememberSort': instance.rememberSort,
  'librarySortAscending': instance.librarySortAscending,
  'authorSortAscending': instance.authorSortAscending,
  'seriesSortAscending': instance.seriesSortAscending,
  'downloadSortAscending': instance.downloadSortAscending,
  'audiobookSortValue': _$AudiobookSortEnumMap[instance.audiobookSortValue]!,
  'podcastSortValue': _$PodcastSortEnumMap[instance.podcastSortValue]!,
  'authorSortValue': _$AuthorSortEnumMap[instance.authorSortValue]!,
  'seriesSortValue': _$SeriesSortEnumMap[instance.seriesSortValue]!,
  'downloadSortValue': _$DownloadSortEnumMap[instance.downloadSortValue]!,
  'fadeOnSleep': instance.fadeOnSleep,
  'fadeOnSleepDuration': instance.fadeOnSleepDuration.inMicroseconds,
  'fadeOnSleepMinVolume': instance.fadeOnSleepMinVolume,
  'pinnedPlayerActions': instance.pinnedPlayerActions
      .map((e) => _$FullPlayerActionsEnumMap[e]!)
      .toList(),
  'scrollThumbVisibility': instance.scrollThumbVisibility,
  'scrollThumbDuration': instance.scrollThumbDuration.inMicroseconds,
  'scrollThumbHeight': instance.scrollThumbHeight,
  'scrollThumbWidth': instance.scrollThumbWidth,
  'showMiniPlayerSeekButtons': instance.showMiniPlayerSeekButtons,
  'playerBackgroundTheme':
      _$PlayerBackgroundThemeEnumMap[instance.playerBackgroundTheme]!,
  'playbackControlsLayout':
      _$PlaybackControlsLayoutEnumMap[instance.playbackControlsLayout]!,
  'showChapterProgressSlider': instance.showChapterProgressSlider,
  'showCoverInFullPlayer': instance.showCoverInFullPlayer,
  'scaleTimeBySpeed': instance.scaleTimeBySpeed,
  'osNotificationCanSeek': instance.osNotificationCanSeek,
  'osNotificationCanSkip': instance.osNotificationCanSkip,
  'osNotificationCanSkipChapter': instance.osNotificationCanSkipChapter,
  'osNotificationCanStop': instance.osNotificationCanStop,
  'osNotificationCanSpeed': instance.osNotificationCanSpeed,
  'hardwareClickToSkipChapters': instance.hardwareClickToSkipChapters,
  'interruptionSkipBackward': instance.interruptionSkipBackward.inMicroseconds,
  'interruptionLongSkipThreshold':
      instance.interruptionLongSkipThreshold.inMicroseconds,
  'interruptionLongSkipBackward':
      instance.interruptionLongSkipBackward.inMicroseconds,
  'progressEndLabel': _$ProgressEndLabelEnumMap[instance.progressEndLabel]!,
  'miniplayerSubtitleMode':
      _$MiniplayerSubtitleModeEnumMap[instance.miniplayerSubtitleMode]!,
  'homeShelves': instance.homeShelves
      .map((e) => _$ShelfIdentityEnumMap[e]!)
      .toList(),
  'shakeDuringSleepTimer':
      _$ShakeDuringSleepTimerActionEnumMap[instance.shakeDuringSleepTimer]!,
  'shakeSleepTimerAddMinutes': instance.shakeSleepTimerAddMinutes,
  'shakeSensitivity': _$ShakeSensitivityEnumMap[instance.shakeSensitivity]!,
  'useNowPlayingTheme': instance.useNowPlayingTheme,
  'parallelDownloads': instance.parallelDownloads,
  'autoDeleteListenedDownloads': instance.autoDeleteListenedDownloads,
  'autoDeleteListenedDelay': instance.autoDeleteListenedDelay.inMicroseconds,
  'libraryPageSize': instance.libraryPageSize,
  'seriesPageSize': instance.seriesPageSize,
  'isSleepWindowOn': instance.isSleepWindowOn,
  'sleepWindow': <String, dynamic>{
    r'$1': instance.sleepWindow.$1,
    r'$2': instance.sleepWindow.$2,
  },
  'sleepTimerWindowDuration': instance.sleepTimerWindowDuration.inMicroseconds,
  'playOnStartup': instance.playOnStartup,
  'imageResolutionGridView': instance.imageResolutionGridView,
  'imageResolutionListView': instance.imageResolutionListView,
  'imageMaxSize': instance.imageMaxSize,
  'stackedImagesCardMaxWidth': instance.stackedImagesCardMaxWidth,
  'listViewImageSize': instance.listViewImageSize,
  'showNavbarAlways': instance.showNavbarAlways,
  'offlineMode': instance.offlineMode,
  'defaultDownloadsLocationAudiobooks':
      ?instance.defaultDownloadsLocationAudiobooks,
  'defaultDownloadsLocationPodcasts':
      ?instance.defaultDownloadsLocationPodcasts,
  'useWavySlider': instance.useWavySlider,
  'isEqualizerEnabled': instance.isEqualizerEnabled,
  'equalizerPresetId': instance.equalizerPresetId,
  'loudnessGainDb': instance.loudnessGainDb,
};

const _$NavTargetEnumMap = {
  NavTarget.home: 'home',
  NavTarget.latest: 'latest',
  NavTarget.library: 'library',
  NavTarget.series: 'series',
  NavTarget.downloads: 'downloads',
  NavTarget.collections: 'collections',
  NavTarget.authors: 'authors',
  NavTarget.playlists: 'playlists',
  NavTarget.more: 'more',
};

const _$DisplayModeEnumMap = {
  DisplayMode.comfortable: 'comfortable',
  DisplayMode.compact: 'compact',
  DisplayMode.coverOnly: 'coverOnly',
  DisplayMode.listView: 'listView',
};

const _$NavigationDestinationLabelBehaviorEnumMap = {
  NavigationDestinationLabelBehavior.alwaysShow: 'alwaysShow',
  NavigationDestinationLabelBehavior.alwaysHide: 'alwaysHide',
  NavigationDestinationLabelBehavior.onlyShowSelected: 'onlyShowSelected',
};

const _$AudiobookSortEnumMap = {
  AudiobookSort.title: 'title',
  AudiobookSort.authorName: 'authorName',
  AudiobookSort.authorNameLF: 'authorNameLF',
  AudiobookSort.addedAt: 'addedAt',
  AudiobookSort.publishedYear: 'publishedYear',
  AudiobookSort.size: 'size',
  AudiobookSort.duration: 'duration',
  AudiobookSort.fileBirthTime: 'fileBirthTime',
  AudiobookSort.fileModified: 'fileModified',
  AudiobookSort.progressLastUpdated: 'progressLastUpdated',
  AudiobookSort.progressStartedAt: 'progressStartedAt',
  AudiobookSort.progressFinishedAt: 'progressFinishedAt',
  AudiobookSort.random: 'random',
};

const _$PodcastSortEnumMap = {
  PodcastSort.addedAt: 'addedAt',
  PodcastSort.size: 'size',
  PodcastSort.birthTime: 'birthTime',
  PodcastSort.mtime: 'mtime',
  PodcastSort.author: 'author',
  PodcastSort.title: 'title',
  PodcastSort.numEpisodes: 'numEpisodes',
  PodcastSort.random: 'random',
};

const _$AuthorSortEnumMap = {
  AuthorSort.name: 'name',
  AuthorSort.lastFirst: 'lastFirst',
  AuthorSort.addedAt: 'addedAt',
  AuthorSort.updatedAt: 'updatedAt',
  AuthorSort.numBooks: 'numBooks',
};

const _$SeriesSortEnumMap = {
  SeriesSort.name: 'name',
  SeriesSort.addedAt: 'addedAt',
  SeriesSort.lastBookAdded: 'lastBookAdded',
  SeriesSort.lastBookUpdated: 'lastBookUpdated',
  SeriesSort.totalDuration: 'totalDuration',
  SeriesSort.numBooks: 'numBooks',
  SeriesSort.random: 'random',
};

const _$DownloadSortEnumMap = {
  DownloadSort.title: 'title',
  DownloadSort.author: 'author',
  DownloadSort.size: 'size',
  DownloadSort.added: 'added',
  DownloadSort.lastListened: 'lastListened',
};

const _$FullPlayerActionsEnumMap = {
  FullPlayerActions.history: 'history',
  FullPlayerActions.chapters: 'chapters',
  FullPlayerActions.sleep: 'sleep',
  FullPlayerActions.speed: 'speed',
  FullPlayerActions.volume: 'volume',
  FullPlayerActions.bookmarks: 'bookmarks',
  FullPlayerActions.equalizer: 'equalizer',
  FullPlayerActions.queue: 'queue',
};

const _$PlayerBackgroundThemeEnumMap = {
  PlayerBackgroundTheme.none: 'none',
  PlayerBackgroundTheme.colored: 'colored',
  PlayerBackgroundTheme.gradient: 'gradient',
  PlayerBackgroundTheme.blur: 'blur',
};

const _$PlaybackControlsLayoutEnumMap = {
  PlaybackControlsLayout.defaultLayout: 'defaultLayout',
  PlaybackControlsLayout.compact: 'compact',
  PlaybackControlsLayout.big: 'big',
};

const _$ProgressEndLabelEnumMap = {
  ProgressEndLabel.total: 'total',
  ProgressEndLabel.remaining: 'remaining',
};

const _$MiniplayerSubtitleModeEnumMap = {
  MiniplayerSubtitleMode.remaining: 'remaining',
  MiniplayerSubtitleMode.position: 'position',
  MiniplayerSubtitleMode.both: 'both',
};

const _$ShelfIdentityEnumMap = {
  ShelfIdentity.continueListening: 'continueListening',
  ShelfIdentity.continueSeries: 'continueSeries',
  ShelfIdentity.discover: 'discover',
  ShelfIdentity.recentlyAdded: 'recentlyAdded',
  ShelfIdentity.recentSeries: 'recentSeries',
  ShelfIdentity.newestAuthors: 'newestAuthors',
  ShelfIdentity.newestEpisodes: 'newestEpisodes',
  ShelfIdentity.listenAgain: 'listenAgain',
};

const _$ShakeDuringSleepTimerActionEnumMap = {
  ShakeDuringSleepTimerAction.off: 'off',
  ShakeDuringSleepTimerAction.addTime: 'addTime',
  ShakeDuringSleepTimerAction.restart: 'restart',
};

const _$ShakeSensitivityEnumMap = {
  ShakeSensitivity.low: 'low',
  ShakeSensitivity.medium: 'medium',
  ShakeSensitivity.high: 'high',
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);
