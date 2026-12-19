// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSettings {

@noCodeGen String get userId; Library? get currentLibrary; List<NavTarget> get navTargets; List<NavTarget> get hiddenNavTargets; DisplayMode get libraryDisplayMode; bool get collapseSeries; DisplayMode get seriesDisplayMode; DisplayMode get authorDisplayMode; NavTarget get startupNav; NavigationDestinationLabelBehavior get navLabelBehavior; String get dateTimeFormat; String get fontFamily; double get fontScale; Duration get skipForward; Duration get skipBackward; double get speed; int get stackedImagesVisible; int get historyLimit; bool get downloadOnUnmeteredOnly; bool get showChapterPositionInHistory; bool get useBinaryBytes; Duration get minBufferDuration; double get marqueeSpeed; bool get rememberSort; bool get librarySortAscending; bool get authorSortAscending; bool get seriesSortAscending; bool get downloadSortAscending; AudiobookSort get audiobookSortValue; PodcastSort get podcastSortValue; AuthorSort get authorSortValue; SeriesSort get seriesSortValue; DownloadSort get downloadSortValue; bool get fadeOnSleep; Duration get fadeOnSleepDuration; double get fadeOnSleepMinVolume; List<FullPlayerActions> get pinnedPlayerActions; bool get scrollThumbVisibility; Duration get scrollThumbDuration; double get scrollThumbHeight; double get scrollThumbWidth; bool get showMiniPlayerSeekButtons; PlayerBackgroundTheme get playerBackgroundTheme; PlaybackControlsLayout get playbackControlsLayout; bool get showChapterProgressSlider; bool get showCoverInFullPlayer; bool get scaleTimeBySpeed; bool get osNotificationCanSeek; bool get osNotificationCanSkip; bool get osNotificationCanSkipChapter; bool get osNotificationCanStop; bool get osNotificationCanSpeed; bool get hardwareClickToSkipChapters; Duration get interruptionSkipBackward; Duration get interruptionLongSkipThreshold; Duration get interruptionLongSkipBackward; ProgressEndLabel get progressEndLabel; MiniplayerSubtitleMode get miniplayerSubtitleMode; List<ShelfIdentity> get homeShelves; ShakeDuringSleepTimerAction get shakeDuringSleepTimer; int get shakeSleepTimerAddMinutes; ShakeSensitivity get shakeSensitivity; bool get useNowPlayingTheme; int get parallelDownloads; bool get autoDeleteListenedDownloads; Duration get autoDeleteListenedDelay; int get libraryPageSize; int get seriesPageSize; bool get isSleepWindowOn; (int, int,) get sleepWindow; Duration get sleepTimerWindowDuration; bool get playOnStartup; int get imageResolutionGridView; int get imageResolutionListView; double get imageMaxSize; double get stackedImagesCardMaxWidth; double get listViewImageSize; bool get showNavbarAlways; bool get offlineMode; String? get defaultDownloadsLocationAudiobooks; String? get defaultDownloadsLocationPodcasts; bool get useWavySlider; bool get isEqualizerEnabled; String get equalizerPresetId; double get loudnessGainDb;
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<UserSettings> get copyWith => _$UserSettingsCopyWithImpl<UserSettings>(this as UserSettings, _$identity);

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSettings&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.currentLibrary, _this.currentLibrary) || other.currentLibrary == _this.currentLibrary)&&const DeepCollectionEquality().equals(other.navTargets, _this.navTargets)&&const DeepCollectionEquality().equals(other.hiddenNavTargets, _this.hiddenNavTargets)&&(identical(other.libraryDisplayMode, _this.libraryDisplayMode) || other.libraryDisplayMode == _this.libraryDisplayMode)&&(identical(other.collapseSeries, _this.collapseSeries) || other.collapseSeries == _this.collapseSeries)&&(identical(other.seriesDisplayMode, _this.seriesDisplayMode) || other.seriesDisplayMode == _this.seriesDisplayMode)&&(identical(other.authorDisplayMode, _this.authorDisplayMode) || other.authorDisplayMode == _this.authorDisplayMode)&&(identical(other.startupNav, _this.startupNav) || other.startupNav == _this.startupNav)&&(identical(other.navLabelBehavior, _this.navLabelBehavior) || other.navLabelBehavior == _this.navLabelBehavior)&&(identical(other.dateTimeFormat, _this.dateTimeFormat) || other.dateTimeFormat == _this.dateTimeFormat)&&(identical(other.fontFamily, _this.fontFamily) || other.fontFamily == _this.fontFamily)&&(identical(other.fontScale, _this.fontScale) || other.fontScale == _this.fontScale)&&(identical(other.skipForward, _this.skipForward) || other.skipForward == _this.skipForward)&&(identical(other.skipBackward, _this.skipBackward) || other.skipBackward == _this.skipBackward)&&(identical(other.speed, _this.speed) || other.speed == _this.speed)&&(identical(other.stackedImagesVisible, _this.stackedImagesVisible) || other.stackedImagesVisible == _this.stackedImagesVisible)&&(identical(other.historyLimit, _this.historyLimit) || other.historyLimit == _this.historyLimit)&&(identical(other.downloadOnUnmeteredOnly, _this.downloadOnUnmeteredOnly) || other.downloadOnUnmeteredOnly == _this.downloadOnUnmeteredOnly)&&(identical(other.showChapterPositionInHistory, _this.showChapterPositionInHistory) || other.showChapterPositionInHistory == _this.showChapterPositionInHistory)&&(identical(other.useBinaryBytes, _this.useBinaryBytes) || other.useBinaryBytes == _this.useBinaryBytes)&&(identical(other.minBufferDuration, _this.minBufferDuration) || other.minBufferDuration == _this.minBufferDuration)&&(identical(other.marqueeSpeed, _this.marqueeSpeed) || other.marqueeSpeed == _this.marqueeSpeed)&&(identical(other.rememberSort, _this.rememberSort) || other.rememberSort == _this.rememberSort)&&(identical(other.librarySortAscending, _this.librarySortAscending) || other.librarySortAscending == _this.librarySortAscending)&&(identical(other.authorSortAscending, _this.authorSortAscending) || other.authorSortAscending == _this.authorSortAscending)&&(identical(other.seriesSortAscending, _this.seriesSortAscending) || other.seriesSortAscending == _this.seriesSortAscending)&&(identical(other.downloadSortAscending, _this.downloadSortAscending) || other.downloadSortAscending == _this.downloadSortAscending)&&(identical(other.audiobookSortValue, _this.audiobookSortValue) || other.audiobookSortValue == _this.audiobookSortValue)&&(identical(other.podcastSortValue, _this.podcastSortValue) || other.podcastSortValue == _this.podcastSortValue)&&(identical(other.authorSortValue, _this.authorSortValue) || other.authorSortValue == _this.authorSortValue)&&(identical(other.seriesSortValue, _this.seriesSortValue) || other.seriesSortValue == _this.seriesSortValue)&&(identical(other.downloadSortValue, _this.downloadSortValue) || other.downloadSortValue == _this.downloadSortValue)&&(identical(other.fadeOnSleep, _this.fadeOnSleep) || other.fadeOnSleep == _this.fadeOnSleep)&&(identical(other.fadeOnSleepDuration, _this.fadeOnSleepDuration) || other.fadeOnSleepDuration == _this.fadeOnSleepDuration)&&(identical(other.fadeOnSleepMinVolume, _this.fadeOnSleepMinVolume) || other.fadeOnSleepMinVolume == _this.fadeOnSleepMinVolume)&&const DeepCollectionEquality().equals(other.pinnedPlayerActions, _this.pinnedPlayerActions)&&(identical(other.scrollThumbVisibility, _this.scrollThumbVisibility) || other.scrollThumbVisibility == _this.scrollThumbVisibility)&&(identical(other.scrollThumbDuration, _this.scrollThumbDuration) || other.scrollThumbDuration == _this.scrollThumbDuration)&&(identical(other.scrollThumbHeight, _this.scrollThumbHeight) || other.scrollThumbHeight == _this.scrollThumbHeight)&&(identical(other.scrollThumbWidth, _this.scrollThumbWidth) || other.scrollThumbWidth == _this.scrollThumbWidth)&&(identical(other.showMiniPlayerSeekButtons, _this.showMiniPlayerSeekButtons) || other.showMiniPlayerSeekButtons == _this.showMiniPlayerSeekButtons)&&(identical(other.playerBackgroundTheme, _this.playerBackgroundTheme) || other.playerBackgroundTheme == _this.playerBackgroundTheme)&&(identical(other.playbackControlsLayout, _this.playbackControlsLayout) || other.playbackControlsLayout == _this.playbackControlsLayout)&&(identical(other.showChapterProgressSlider, _this.showChapterProgressSlider) || other.showChapterProgressSlider == _this.showChapterProgressSlider)&&(identical(other.showCoverInFullPlayer, _this.showCoverInFullPlayer) || other.showCoverInFullPlayer == _this.showCoverInFullPlayer)&&(identical(other.scaleTimeBySpeed, _this.scaleTimeBySpeed) || other.scaleTimeBySpeed == _this.scaleTimeBySpeed)&&(identical(other.osNotificationCanSeek, _this.osNotificationCanSeek) || other.osNotificationCanSeek == _this.osNotificationCanSeek)&&(identical(other.osNotificationCanSkip, _this.osNotificationCanSkip) || other.osNotificationCanSkip == _this.osNotificationCanSkip)&&(identical(other.osNotificationCanSkipChapter, _this.osNotificationCanSkipChapter) || other.osNotificationCanSkipChapter == _this.osNotificationCanSkipChapter)&&(identical(other.osNotificationCanStop, _this.osNotificationCanStop) || other.osNotificationCanStop == _this.osNotificationCanStop)&&(identical(other.osNotificationCanSpeed, _this.osNotificationCanSpeed) || other.osNotificationCanSpeed == _this.osNotificationCanSpeed)&&(identical(other.hardwareClickToSkipChapters, _this.hardwareClickToSkipChapters) || other.hardwareClickToSkipChapters == _this.hardwareClickToSkipChapters)&&(identical(other.interruptionSkipBackward, _this.interruptionSkipBackward) || other.interruptionSkipBackward == _this.interruptionSkipBackward)&&(identical(other.interruptionLongSkipThreshold, _this.interruptionLongSkipThreshold) || other.interruptionLongSkipThreshold == _this.interruptionLongSkipThreshold)&&(identical(other.interruptionLongSkipBackward, _this.interruptionLongSkipBackward) || other.interruptionLongSkipBackward == _this.interruptionLongSkipBackward)&&(identical(other.progressEndLabel, _this.progressEndLabel) || other.progressEndLabel == _this.progressEndLabel)&&(identical(other.miniplayerSubtitleMode, _this.miniplayerSubtitleMode) || other.miniplayerSubtitleMode == _this.miniplayerSubtitleMode)&&const DeepCollectionEquality().equals(other.homeShelves, _this.homeShelves)&&(identical(other.shakeDuringSleepTimer, _this.shakeDuringSleepTimer) || other.shakeDuringSleepTimer == _this.shakeDuringSleepTimer)&&(identical(other.shakeSleepTimerAddMinutes, _this.shakeSleepTimerAddMinutes) || other.shakeSleepTimerAddMinutes == _this.shakeSleepTimerAddMinutes)&&(identical(other.shakeSensitivity, _this.shakeSensitivity) || other.shakeSensitivity == _this.shakeSensitivity)&&(identical(other.useNowPlayingTheme, _this.useNowPlayingTheme) || other.useNowPlayingTheme == _this.useNowPlayingTheme)&&(identical(other.parallelDownloads, _this.parallelDownloads) || other.parallelDownloads == _this.parallelDownloads)&&(identical(other.autoDeleteListenedDownloads, _this.autoDeleteListenedDownloads) || other.autoDeleteListenedDownloads == _this.autoDeleteListenedDownloads)&&(identical(other.autoDeleteListenedDelay, _this.autoDeleteListenedDelay) || other.autoDeleteListenedDelay == _this.autoDeleteListenedDelay)&&(identical(other.libraryPageSize, _this.libraryPageSize) || other.libraryPageSize == _this.libraryPageSize)&&(identical(other.seriesPageSize, _this.seriesPageSize) || other.seriesPageSize == _this.seriesPageSize)&&(identical(other.isSleepWindowOn, _this.isSleepWindowOn) || other.isSleepWindowOn == _this.isSleepWindowOn)&&(identical(other.sleepWindow, _this.sleepWindow) || other.sleepWindow == _this.sleepWindow)&&(identical(other.sleepTimerWindowDuration, _this.sleepTimerWindowDuration) || other.sleepTimerWindowDuration == _this.sleepTimerWindowDuration)&&(identical(other.playOnStartup, _this.playOnStartup) || other.playOnStartup == _this.playOnStartup)&&(identical(other.imageResolutionGridView, _this.imageResolutionGridView) || other.imageResolutionGridView == _this.imageResolutionGridView)&&(identical(other.imageResolutionListView, _this.imageResolutionListView) || other.imageResolutionListView == _this.imageResolutionListView)&&(identical(other.imageMaxSize, _this.imageMaxSize) || other.imageMaxSize == _this.imageMaxSize)&&(identical(other.stackedImagesCardMaxWidth, _this.stackedImagesCardMaxWidth) || other.stackedImagesCardMaxWidth == _this.stackedImagesCardMaxWidth)&&(identical(other.listViewImageSize, _this.listViewImageSize) || other.listViewImageSize == _this.listViewImageSize)&&(identical(other.showNavbarAlways, _this.showNavbarAlways) || other.showNavbarAlways == _this.showNavbarAlways)&&(identical(other.offlineMode, _this.offlineMode) || other.offlineMode == _this.offlineMode)&&(identical(other.defaultDownloadsLocationAudiobooks, _this.defaultDownloadsLocationAudiobooks) || other.defaultDownloadsLocationAudiobooks == _this.defaultDownloadsLocationAudiobooks)&&(identical(other.defaultDownloadsLocationPodcasts, _this.defaultDownloadsLocationPodcasts) || other.defaultDownloadsLocationPodcasts == _this.defaultDownloadsLocationPodcasts)&&(identical(other.useWavySlider, _this.useWavySlider) || other.useWavySlider == _this.useWavySlider)&&(identical(other.isEqualizerEnabled, _this.isEqualizerEnabled) || other.isEqualizerEnabled == _this.isEqualizerEnabled)&&(identical(other.equalizerPresetId, _this.equalizerPresetId) || other.equalizerPresetId == _this.equalizerPresetId)&&(identical(other.loudnessGainDb, _this.loudnessGainDb) || other.loudnessGainDb == _this.loudnessGainDb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSettings;
  return Object.hashAll([runtimeType,_this.userId,_this.currentLibrary,const DeepCollectionEquality().hash(_this.navTargets),const DeepCollectionEquality().hash(_this.hiddenNavTargets),_this.libraryDisplayMode,_this.collapseSeries,_this.seriesDisplayMode,_this.authorDisplayMode,_this.startupNav,_this.navLabelBehavior,_this.dateTimeFormat,_this.fontFamily,_this.fontScale,_this.skipForward,_this.skipBackward,_this.speed,_this.stackedImagesVisible,_this.historyLimit,_this.downloadOnUnmeteredOnly,_this.showChapterPositionInHistory,_this.useBinaryBytes,_this.minBufferDuration,_this.marqueeSpeed,_this.rememberSort,_this.librarySortAscending,_this.authorSortAscending,_this.seriesSortAscending,_this.downloadSortAscending,_this.audiobookSortValue,_this.podcastSortValue,_this.authorSortValue,_this.seriesSortValue,_this.downloadSortValue,_this.fadeOnSleep,_this.fadeOnSleepDuration,_this.fadeOnSleepMinVolume,const DeepCollectionEquality().hash(_this.pinnedPlayerActions),_this.scrollThumbVisibility,_this.scrollThumbDuration,_this.scrollThumbHeight,_this.scrollThumbWidth,_this.showMiniPlayerSeekButtons,_this.playerBackgroundTheme,_this.playbackControlsLayout,_this.showChapterProgressSlider,_this.showCoverInFullPlayer,_this.scaleTimeBySpeed,_this.osNotificationCanSeek,_this.osNotificationCanSkip,_this.osNotificationCanSkipChapter,_this.osNotificationCanStop,_this.osNotificationCanSpeed,_this.hardwareClickToSkipChapters,_this.interruptionSkipBackward,_this.interruptionLongSkipThreshold,_this.interruptionLongSkipBackward,_this.progressEndLabel,_this.miniplayerSubtitleMode,const DeepCollectionEquality().hash(_this.homeShelves),_this.shakeDuringSleepTimer,_this.shakeSleepTimerAddMinutes,_this.shakeSensitivity,_this.useNowPlayingTheme,_this.parallelDownloads,_this.autoDeleteListenedDownloads,_this.autoDeleteListenedDelay,_this.libraryPageSize,_this.seriesPageSize,_this.isSleepWindowOn,_this.sleepWindow,_this.sleepTimerWindowDuration,_this.playOnStartup,_this.imageResolutionGridView,_this.imageResolutionListView,_this.imageMaxSize,_this.stackedImagesCardMaxWidth,_this.listViewImageSize,_this.showNavbarAlways,_this.offlineMode,_this.defaultDownloadsLocationAudiobooks,_this.defaultDownloadsLocationPodcasts,_this.useWavySlider,_this.isEqualizerEnabled,_this.equalizerPresetId,_this.loudnessGainDb]);
}

@override
String toString() {
  final _this = this as UserSettings;
  return 'UserSettings(userId: ${_this.userId}, currentLibrary: ${_this.currentLibrary}, navTargets: ${_this.navTargets}, hiddenNavTargets: ${_this.hiddenNavTargets}, libraryDisplayMode: ${_this.libraryDisplayMode}, collapseSeries: ${_this.collapseSeries}, seriesDisplayMode: ${_this.seriesDisplayMode}, authorDisplayMode: ${_this.authorDisplayMode}, startupNav: ${_this.startupNav}, navLabelBehavior: ${_this.navLabelBehavior}, dateTimeFormat: ${_this.dateTimeFormat}, fontFamily: ${_this.fontFamily}, fontScale: ${_this.fontScale}, skipForward: ${_this.skipForward}, skipBackward: ${_this.skipBackward}, speed: ${_this.speed}, stackedImagesVisible: ${_this.stackedImagesVisible}, historyLimit: ${_this.historyLimit}, downloadOnUnmeteredOnly: ${_this.downloadOnUnmeteredOnly}, showChapterPositionInHistory: ${_this.showChapterPositionInHistory}, useBinaryBytes: ${_this.useBinaryBytes}, minBufferDuration: ${_this.minBufferDuration}, marqueeSpeed: ${_this.marqueeSpeed}, rememberSort: ${_this.rememberSort}, librarySortAscending: ${_this.librarySortAscending}, authorSortAscending: ${_this.authorSortAscending}, seriesSortAscending: ${_this.seriesSortAscending}, downloadSortAscending: ${_this.downloadSortAscending}, audiobookSortValue: ${_this.audiobookSortValue}, podcastSortValue: ${_this.podcastSortValue}, authorSortValue: ${_this.authorSortValue}, seriesSortValue: ${_this.seriesSortValue}, downloadSortValue: ${_this.downloadSortValue}, fadeOnSleep: ${_this.fadeOnSleep}, fadeOnSleepDuration: ${_this.fadeOnSleepDuration}, fadeOnSleepMinVolume: ${_this.fadeOnSleepMinVolume}, pinnedPlayerActions: ${_this.pinnedPlayerActions}, scrollThumbVisibility: ${_this.scrollThumbVisibility}, scrollThumbDuration: ${_this.scrollThumbDuration}, scrollThumbHeight: ${_this.scrollThumbHeight}, scrollThumbWidth: ${_this.scrollThumbWidth}, showMiniPlayerSeekButtons: ${_this.showMiniPlayerSeekButtons}, playerBackgroundTheme: ${_this.playerBackgroundTheme}, playbackControlsLayout: ${_this.playbackControlsLayout}, showChapterProgressSlider: ${_this.showChapterProgressSlider}, showCoverInFullPlayer: ${_this.showCoverInFullPlayer}, scaleTimeBySpeed: ${_this.scaleTimeBySpeed}, osNotificationCanSeek: ${_this.osNotificationCanSeek}, osNotificationCanSkip: ${_this.osNotificationCanSkip}, osNotificationCanSkipChapter: ${_this.osNotificationCanSkipChapter}, osNotificationCanStop: ${_this.osNotificationCanStop}, osNotificationCanSpeed: ${_this.osNotificationCanSpeed}, hardwareClickToSkipChapters: ${_this.hardwareClickToSkipChapters}, interruptionSkipBackward: ${_this.interruptionSkipBackward}, interruptionLongSkipThreshold: ${_this.interruptionLongSkipThreshold}, interruptionLongSkipBackward: ${_this.interruptionLongSkipBackward}, progressEndLabel: ${_this.progressEndLabel}, miniplayerSubtitleMode: ${_this.miniplayerSubtitleMode}, homeShelves: ${_this.homeShelves}, shakeDuringSleepTimer: ${_this.shakeDuringSleepTimer}, shakeSleepTimerAddMinutes: ${_this.shakeSleepTimerAddMinutes}, shakeSensitivity: ${_this.shakeSensitivity}, useNowPlayingTheme: ${_this.useNowPlayingTheme}, parallelDownloads: ${_this.parallelDownloads}, autoDeleteListenedDownloads: ${_this.autoDeleteListenedDownloads}, autoDeleteListenedDelay: ${_this.autoDeleteListenedDelay}, libraryPageSize: ${_this.libraryPageSize}, seriesPageSize: ${_this.seriesPageSize}, isSleepWindowOn: ${_this.isSleepWindowOn}, sleepWindow: ${_this.sleepWindow}, sleepTimerWindowDuration: ${_this.sleepTimerWindowDuration}, playOnStartup: ${_this.playOnStartup}, imageResolutionGridView: ${_this.imageResolutionGridView}, imageResolutionListView: ${_this.imageResolutionListView}, imageMaxSize: ${_this.imageMaxSize}, stackedImagesCardMaxWidth: ${_this.stackedImagesCardMaxWidth}, listViewImageSize: ${_this.listViewImageSize}, showNavbarAlways: ${_this.showNavbarAlways}, offlineMode: ${_this.offlineMode}, defaultDownloadsLocationAudiobooks: ${_this.defaultDownloadsLocationAudiobooks}, defaultDownloadsLocationPodcasts: ${_this.defaultDownloadsLocationPodcasts}, useWavySlider: ${_this.useWavySlider}, isEqualizerEnabled: ${_this.isEqualizerEnabled}, equalizerPresetId: ${_this.equalizerPresetId}, loudnessGainDb: ${_this.loudnessGainDb})';
}


}

/// @nodoc
abstract mixin class $UserSettingsCopyWith<$Res>  {
  factory $UserSettingsCopyWith(UserSettings value, $Res Function(UserSettings) _then) = _$UserSettingsCopyWithImpl;
@useResult
$Res call({
@noCodeGen String userId, Library? currentLibrary, List<NavTarget> navTargets, List<NavTarget> hiddenNavTargets, DisplayMode libraryDisplayMode, bool collapseSeries, DisplayMode seriesDisplayMode, DisplayMode authorDisplayMode, NavTarget startupNav, NavigationDestinationLabelBehavior navLabelBehavior, String dateTimeFormat, String fontFamily, double fontScale, Duration skipForward, Duration skipBackward, double speed, int stackedImagesVisible, int historyLimit, bool downloadOnUnmeteredOnly, bool showChapterPositionInHistory, bool useBinaryBytes, Duration minBufferDuration, double marqueeSpeed, bool rememberSort, bool librarySortAscending, bool authorSortAscending, bool seriesSortAscending, bool downloadSortAscending, AudiobookSort audiobookSortValue, PodcastSort podcastSortValue, AuthorSort authorSortValue, SeriesSort seriesSortValue, DownloadSort downloadSortValue, bool fadeOnSleep, Duration fadeOnSleepDuration, double fadeOnSleepMinVolume, List<FullPlayerActions> pinnedPlayerActions, bool scrollThumbVisibility, Duration scrollThumbDuration, double scrollThumbHeight, double scrollThumbWidth, bool showMiniPlayerSeekButtons, PlayerBackgroundTheme playerBackgroundTheme, PlaybackControlsLayout playbackControlsLayout, bool showChapterProgressSlider, bool showCoverInFullPlayer, bool scaleTimeBySpeed, bool osNotificationCanSeek, bool osNotificationCanSkip, bool osNotificationCanSkipChapter, bool osNotificationCanStop, bool osNotificationCanSpeed, bool hardwareClickToSkipChapters, Duration interruptionSkipBackward, Duration interruptionLongSkipThreshold, Duration interruptionLongSkipBackward, ProgressEndLabel progressEndLabel, MiniplayerSubtitleMode miniplayerSubtitleMode, List<ShelfIdentity> homeShelves, ShakeDuringSleepTimerAction shakeDuringSleepTimer, int shakeSleepTimerAddMinutes, ShakeSensitivity shakeSensitivity, bool useNowPlayingTheme, int parallelDownloads, bool autoDeleteListenedDownloads, Duration autoDeleteListenedDelay, int libraryPageSize, int seriesPageSize, bool isSleepWindowOn, (int, int,) sleepWindow, Duration sleepTimerWindowDuration, bool playOnStartup, int imageResolutionGridView, int imageResolutionListView, double imageMaxSize, double stackedImagesCardMaxWidth, double listViewImageSize, bool showNavbarAlways, bool offlineMode, String? defaultDownloadsLocationAudiobooks, String? defaultDownloadsLocationPodcasts, bool useWavySlider, bool isEqualizerEnabled, String equalizerPresetId, double loudnessGainDb
});


$LibraryCopyWith<$Res>? get currentLibrary;

}
/// @nodoc
class _$UserSettingsCopyWithImpl<$Res>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._self, this._then);

  final UserSettings _self;
  final $Res Function(UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? currentLibrary = freezed,Object? navTargets = null,Object? hiddenNavTargets = null,Object? libraryDisplayMode = null,Object? collapseSeries = null,Object? seriesDisplayMode = null,Object? authorDisplayMode = null,Object? startupNav = null,Object? navLabelBehavior = null,Object? dateTimeFormat = null,Object? fontFamily = null,Object? fontScale = null,Object? skipForward = null,Object? skipBackward = null,Object? speed = null,Object? stackedImagesVisible = null,Object? historyLimit = null,Object? downloadOnUnmeteredOnly = null,Object? showChapterPositionInHistory = null,Object? useBinaryBytes = null,Object? minBufferDuration = null,Object? marqueeSpeed = null,Object? rememberSort = null,Object? librarySortAscending = null,Object? authorSortAscending = null,Object? seriesSortAscending = null,Object? downloadSortAscending = null,Object? audiobookSortValue = null,Object? podcastSortValue = null,Object? authorSortValue = null,Object? seriesSortValue = null,Object? downloadSortValue = null,Object? fadeOnSleep = null,Object? fadeOnSleepDuration = null,Object? fadeOnSleepMinVolume = null,Object? pinnedPlayerActions = null,Object? scrollThumbVisibility = null,Object? scrollThumbDuration = null,Object? scrollThumbHeight = null,Object? scrollThumbWidth = null,Object? showMiniPlayerSeekButtons = null,Object? playerBackgroundTheme = null,Object? playbackControlsLayout = null,Object? showChapterProgressSlider = null,Object? showCoverInFullPlayer = null,Object? scaleTimeBySpeed = null,Object? osNotificationCanSeek = null,Object? osNotificationCanSkip = null,Object? osNotificationCanSkipChapter = null,Object? osNotificationCanStop = null,Object? osNotificationCanSpeed = null,Object? hardwareClickToSkipChapters = null,Object? interruptionSkipBackward = null,Object? interruptionLongSkipThreshold = null,Object? interruptionLongSkipBackward = null,Object? progressEndLabel = null,Object? miniplayerSubtitleMode = null,Object? homeShelves = null,Object? shakeDuringSleepTimer = null,Object? shakeSleepTimerAddMinutes = null,Object? shakeSensitivity = null,Object? useNowPlayingTheme = null,Object? parallelDownloads = null,Object? autoDeleteListenedDownloads = null,Object? autoDeleteListenedDelay = null,Object? libraryPageSize = null,Object? seriesPageSize = null,Object? isSleepWindowOn = null,Object? sleepWindow = null,Object? sleepTimerWindowDuration = null,Object? playOnStartup = null,Object? imageResolutionGridView = null,Object? imageResolutionListView = null,Object? imageMaxSize = null,Object? stackedImagesCardMaxWidth = null,Object? listViewImageSize = null,Object? showNavbarAlways = null,Object? offlineMode = null,Object? defaultDownloadsLocationAudiobooks = freezed,Object? defaultDownloadsLocationPodcasts = freezed,Object? useWavySlider = null,Object? isEqualizerEnabled = null,Object? equalizerPresetId = null,Object? loudnessGainDb = null,}) {
  return _then(UserSettings(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,currentLibrary: freezed == currentLibrary ? _self.currentLibrary : currentLibrary // ignore: cast_nullable_to_non_nullable
as Library?,navTargets: null == navTargets ? _self.navTargets : navTargets // ignore: cast_nullable_to_non_nullable
as List<NavTarget>,hiddenNavTargets: null == hiddenNavTargets ? _self.hiddenNavTargets : hiddenNavTargets // ignore: cast_nullable_to_non_nullable
as List<NavTarget>,libraryDisplayMode: null == libraryDisplayMode ? _self.libraryDisplayMode : libraryDisplayMode // ignore: cast_nullable_to_non_nullable
as DisplayMode,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,seriesDisplayMode: null == seriesDisplayMode ? _self.seriesDisplayMode : seriesDisplayMode // ignore: cast_nullable_to_non_nullable
as DisplayMode,authorDisplayMode: null == authorDisplayMode ? _self.authorDisplayMode : authorDisplayMode // ignore: cast_nullable_to_non_nullable
as DisplayMode,startupNav: null == startupNav ? _self.startupNav : startupNav // ignore: cast_nullable_to_non_nullable
as NavTarget,navLabelBehavior: null == navLabelBehavior ? _self.navLabelBehavior : navLabelBehavior // ignore: cast_nullable_to_non_nullable
as NavigationDestinationLabelBehavior,dateTimeFormat: null == dateTimeFormat ? _self.dateTimeFormat : dateTimeFormat // ignore: cast_nullable_to_non_nullable
as String,fontFamily: null == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String,fontScale: null == fontScale ? _self.fontScale : fontScale // ignore: cast_nullable_to_non_nullable
as double,skipForward: null == skipForward ? _self.skipForward : skipForward // ignore: cast_nullable_to_non_nullable
as Duration,skipBackward: null == skipBackward ? _self.skipBackward : skipBackward // ignore: cast_nullable_to_non_nullable
as Duration,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,stackedImagesVisible: null == stackedImagesVisible ? _self.stackedImagesVisible : stackedImagesVisible // ignore: cast_nullable_to_non_nullable
as int,historyLimit: null == historyLimit ? _self.historyLimit : historyLimit // ignore: cast_nullable_to_non_nullable
as int,downloadOnUnmeteredOnly: null == downloadOnUnmeteredOnly ? _self.downloadOnUnmeteredOnly : downloadOnUnmeteredOnly // ignore: cast_nullable_to_non_nullable
as bool,showChapterPositionInHistory: null == showChapterPositionInHistory ? _self.showChapterPositionInHistory : showChapterPositionInHistory // ignore: cast_nullable_to_non_nullable
as bool,useBinaryBytes: null == useBinaryBytes ? _self.useBinaryBytes : useBinaryBytes // ignore: cast_nullable_to_non_nullable
as bool,minBufferDuration: null == minBufferDuration ? _self.minBufferDuration : minBufferDuration // ignore: cast_nullable_to_non_nullable
as Duration,marqueeSpeed: null == marqueeSpeed ? _self.marqueeSpeed : marqueeSpeed // ignore: cast_nullable_to_non_nullable
as double,rememberSort: null == rememberSort ? _self.rememberSort : rememberSort // ignore: cast_nullable_to_non_nullable
as bool,librarySortAscending: null == librarySortAscending ? _self.librarySortAscending : librarySortAscending // ignore: cast_nullable_to_non_nullable
as bool,authorSortAscending: null == authorSortAscending ? _self.authorSortAscending : authorSortAscending // ignore: cast_nullable_to_non_nullable
as bool,seriesSortAscending: null == seriesSortAscending ? _self.seriesSortAscending : seriesSortAscending // ignore: cast_nullable_to_non_nullable
as bool,downloadSortAscending: null == downloadSortAscending ? _self.downloadSortAscending : downloadSortAscending // ignore: cast_nullable_to_non_nullable
as bool,audiobookSortValue: null == audiobookSortValue ? _self.audiobookSortValue : audiobookSortValue // ignore: cast_nullable_to_non_nullable
as AudiobookSort,podcastSortValue: null == podcastSortValue ? _self.podcastSortValue : podcastSortValue // ignore: cast_nullable_to_non_nullable
as PodcastSort,authorSortValue: null == authorSortValue ? _self.authorSortValue : authorSortValue // ignore: cast_nullable_to_non_nullable
as AuthorSort,seriesSortValue: null == seriesSortValue ? _self.seriesSortValue : seriesSortValue // ignore: cast_nullable_to_non_nullable
as SeriesSort,downloadSortValue: null == downloadSortValue ? _self.downloadSortValue : downloadSortValue // ignore: cast_nullable_to_non_nullable
as DownloadSort,fadeOnSleep: null == fadeOnSleep ? _self.fadeOnSleep : fadeOnSleep // ignore: cast_nullable_to_non_nullable
as bool,fadeOnSleepDuration: null == fadeOnSleepDuration ? _self.fadeOnSleepDuration : fadeOnSleepDuration // ignore: cast_nullable_to_non_nullable
as Duration,fadeOnSleepMinVolume: null == fadeOnSleepMinVolume ? _self.fadeOnSleepMinVolume : fadeOnSleepMinVolume // ignore: cast_nullable_to_non_nullable
as double,pinnedPlayerActions: null == pinnedPlayerActions ? _self.pinnedPlayerActions : pinnedPlayerActions // ignore: cast_nullable_to_non_nullable
as List<FullPlayerActions>,scrollThumbVisibility: null == scrollThumbVisibility ? _self.scrollThumbVisibility : scrollThumbVisibility // ignore: cast_nullable_to_non_nullable
as bool,scrollThumbDuration: null == scrollThumbDuration ? _self.scrollThumbDuration : scrollThumbDuration // ignore: cast_nullable_to_non_nullable
as Duration,scrollThumbHeight: null == scrollThumbHeight ? _self.scrollThumbHeight : scrollThumbHeight // ignore: cast_nullable_to_non_nullable
as double,scrollThumbWidth: null == scrollThumbWidth ? _self.scrollThumbWidth : scrollThumbWidth // ignore: cast_nullable_to_non_nullable
as double,showMiniPlayerSeekButtons: null == showMiniPlayerSeekButtons ? _self.showMiniPlayerSeekButtons : showMiniPlayerSeekButtons // ignore: cast_nullable_to_non_nullable
as bool,playerBackgroundTheme: null == playerBackgroundTheme ? _self.playerBackgroundTheme : playerBackgroundTheme // ignore: cast_nullable_to_non_nullable
as PlayerBackgroundTheme,playbackControlsLayout: null == playbackControlsLayout ? _self.playbackControlsLayout : playbackControlsLayout // ignore: cast_nullable_to_non_nullable
as PlaybackControlsLayout,showChapterProgressSlider: null == showChapterProgressSlider ? _self.showChapterProgressSlider : showChapterProgressSlider // ignore: cast_nullable_to_non_nullable
as bool,showCoverInFullPlayer: null == showCoverInFullPlayer ? _self.showCoverInFullPlayer : showCoverInFullPlayer // ignore: cast_nullable_to_non_nullable
as bool,scaleTimeBySpeed: null == scaleTimeBySpeed ? _self.scaleTimeBySpeed : scaleTimeBySpeed // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSeek: null == osNotificationCanSeek ? _self.osNotificationCanSeek : osNotificationCanSeek // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSkip: null == osNotificationCanSkip ? _self.osNotificationCanSkip : osNotificationCanSkip // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSkipChapter: null == osNotificationCanSkipChapter ? _self.osNotificationCanSkipChapter : osNotificationCanSkipChapter // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanStop: null == osNotificationCanStop ? _self.osNotificationCanStop : osNotificationCanStop // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSpeed: null == osNotificationCanSpeed ? _self.osNotificationCanSpeed : osNotificationCanSpeed // ignore: cast_nullable_to_non_nullable
as bool,hardwareClickToSkipChapters: null == hardwareClickToSkipChapters ? _self.hardwareClickToSkipChapters : hardwareClickToSkipChapters // ignore: cast_nullable_to_non_nullable
as bool,interruptionSkipBackward: null == interruptionSkipBackward ? _self.interruptionSkipBackward : interruptionSkipBackward // ignore: cast_nullable_to_non_nullable
as Duration,interruptionLongSkipThreshold: null == interruptionLongSkipThreshold ? _self.interruptionLongSkipThreshold : interruptionLongSkipThreshold // ignore: cast_nullable_to_non_nullable
as Duration,interruptionLongSkipBackward: null == interruptionLongSkipBackward ? _self.interruptionLongSkipBackward : interruptionLongSkipBackward // ignore: cast_nullable_to_non_nullable
as Duration,progressEndLabel: null == progressEndLabel ? _self.progressEndLabel : progressEndLabel // ignore: cast_nullable_to_non_nullable
as ProgressEndLabel,miniplayerSubtitleMode: null == miniplayerSubtitleMode ? _self.miniplayerSubtitleMode : miniplayerSubtitleMode // ignore: cast_nullable_to_non_nullable
as MiniplayerSubtitleMode,homeShelves: null == homeShelves ? _self.homeShelves : homeShelves // ignore: cast_nullable_to_non_nullable
as List<ShelfIdentity>,shakeDuringSleepTimer: null == shakeDuringSleepTimer ? _self.shakeDuringSleepTimer : shakeDuringSleepTimer // ignore: cast_nullable_to_non_nullable
as ShakeDuringSleepTimerAction,shakeSleepTimerAddMinutes: null == shakeSleepTimerAddMinutes ? _self.shakeSleepTimerAddMinutes : shakeSleepTimerAddMinutes // ignore: cast_nullable_to_non_nullable
as int,shakeSensitivity: null == shakeSensitivity ? _self.shakeSensitivity : shakeSensitivity // ignore: cast_nullable_to_non_nullable
as ShakeSensitivity,useNowPlayingTheme: null == useNowPlayingTheme ? _self.useNowPlayingTheme : useNowPlayingTheme // ignore: cast_nullable_to_non_nullable
as bool,parallelDownloads: null == parallelDownloads ? _self.parallelDownloads : parallelDownloads // ignore: cast_nullable_to_non_nullable
as int,autoDeleteListenedDownloads: null == autoDeleteListenedDownloads ? _self.autoDeleteListenedDownloads : autoDeleteListenedDownloads // ignore: cast_nullable_to_non_nullable
as bool,autoDeleteListenedDelay: null == autoDeleteListenedDelay ? _self.autoDeleteListenedDelay : autoDeleteListenedDelay // ignore: cast_nullable_to_non_nullable
as Duration,libraryPageSize: null == libraryPageSize ? _self.libraryPageSize : libraryPageSize // ignore: cast_nullable_to_non_nullable
as int,seriesPageSize: null == seriesPageSize ? _self.seriesPageSize : seriesPageSize // ignore: cast_nullable_to_non_nullable
as int,isSleepWindowOn: null == isSleepWindowOn ? _self.isSleepWindowOn : isSleepWindowOn // ignore: cast_nullable_to_non_nullable
as bool,sleepWindow: null == sleepWindow ? _self.sleepWindow : sleepWindow // ignore: cast_nullable_to_non_nullable
as (int, int,),sleepTimerWindowDuration: null == sleepTimerWindowDuration ? _self.sleepTimerWindowDuration : sleepTimerWindowDuration // ignore: cast_nullable_to_non_nullable
as Duration,playOnStartup: null == playOnStartup ? _self.playOnStartup : playOnStartup // ignore: cast_nullable_to_non_nullable
as bool,imageResolutionGridView: null == imageResolutionGridView ? _self.imageResolutionGridView : imageResolutionGridView // ignore: cast_nullable_to_non_nullable
as int,imageResolutionListView: null == imageResolutionListView ? _self.imageResolutionListView : imageResolutionListView // ignore: cast_nullable_to_non_nullable
as int,imageMaxSize: null == imageMaxSize ? _self.imageMaxSize : imageMaxSize // ignore: cast_nullable_to_non_nullable
as double,stackedImagesCardMaxWidth: null == stackedImagesCardMaxWidth ? _self.stackedImagesCardMaxWidth : stackedImagesCardMaxWidth // ignore: cast_nullable_to_non_nullable
as double,listViewImageSize: null == listViewImageSize ? _self.listViewImageSize : listViewImageSize // ignore: cast_nullable_to_non_nullable
as double,showNavbarAlways: null == showNavbarAlways ? _self.showNavbarAlways : showNavbarAlways // ignore: cast_nullable_to_non_nullable
as bool,offlineMode: null == offlineMode ? _self.offlineMode : offlineMode // ignore: cast_nullable_to_non_nullable
as bool,defaultDownloadsLocationAudiobooks: freezed == defaultDownloadsLocationAudiobooks ? _self.defaultDownloadsLocationAudiobooks : defaultDownloadsLocationAudiobooks // ignore: cast_nullable_to_non_nullable
as String?,defaultDownloadsLocationPodcasts: freezed == defaultDownloadsLocationPodcasts ? _self.defaultDownloadsLocationPodcasts : defaultDownloadsLocationPodcasts // ignore: cast_nullable_to_non_nullable
as String?,useWavySlider: null == useWavySlider ? _self.useWavySlider : useWavySlider // ignore: cast_nullable_to_non_nullable
as bool,isEqualizerEnabled: null == isEqualizerEnabled ? _self.isEqualizerEnabled : isEqualizerEnabled // ignore: cast_nullable_to_non_nullable
as bool,equalizerPresetId: null == equalizerPresetId ? _self.equalizerPresetId : equalizerPresetId // ignore: cast_nullable_to_non_nullable
as String,loudnessGainDb: null == loudnessGainDb ? _self.loudnessGainDb : loudnessGainDb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryCopyWith<$Res>? get currentLibrary {
    if (_self.currentLibrary == null) {
    return null;
  }

  return $LibraryCopyWith<$Res>(_self.currentLibrary!, (value) {
    return _then(_self.copyWith(currentLibrary: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserSettings].
extension UserSettingsPatterns on UserSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSettings value)  $default,){
final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSettings value)?  $default,){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@noCodeGen  String userId,  Library? currentLibrary,  List<NavTarget> navTargets,  List<NavTarget> hiddenNavTargets,  DisplayMode libraryDisplayMode,  bool collapseSeries,  DisplayMode seriesDisplayMode,  DisplayMode authorDisplayMode,  NavTarget startupNav,  NavigationDestinationLabelBehavior navLabelBehavior,  String dateTimeFormat,  String fontFamily,  double fontScale,  Duration skipForward,  Duration skipBackward,  double speed,  int stackedImagesVisible,  int historyLimit,  bool downloadOnUnmeteredOnly,  bool showChapterPositionInHistory,  bool useBinaryBytes,  Duration minBufferDuration,  double marqueeSpeed,  bool rememberSort,  bool librarySortAscending,  bool authorSortAscending,  bool seriesSortAscending,  bool downloadSortAscending,  AudiobookSort audiobookSortValue,  PodcastSort podcastSortValue,  AuthorSort authorSortValue,  SeriesSort seriesSortValue,  DownloadSort downloadSortValue,  bool fadeOnSleep,  Duration fadeOnSleepDuration,  double fadeOnSleepMinVolume,  List<FullPlayerActions> pinnedPlayerActions,  bool scrollThumbVisibility,  Duration scrollThumbDuration,  double scrollThumbHeight,  double scrollThumbWidth,  bool showMiniPlayerSeekButtons,  PlayerBackgroundTheme playerBackgroundTheme,  PlaybackControlsLayout playbackControlsLayout,  bool showChapterProgressSlider,  bool showCoverInFullPlayer,  bool scaleTimeBySpeed,  bool osNotificationCanSeek,  bool osNotificationCanSkip,  bool osNotificationCanSkipChapter,  bool osNotificationCanStop,  bool osNotificationCanSpeed,  bool hardwareClickToSkipChapters,  Duration interruptionSkipBackward,  Duration interruptionLongSkipThreshold,  Duration interruptionLongSkipBackward,  ProgressEndLabel progressEndLabel,  MiniplayerSubtitleMode miniplayerSubtitleMode,  List<ShelfIdentity> homeShelves,  ShakeDuringSleepTimerAction shakeDuringSleepTimer,  int shakeSleepTimerAddMinutes,  ShakeSensitivity shakeSensitivity,  bool useNowPlayingTheme,  int parallelDownloads,  bool autoDeleteListenedDownloads,  Duration autoDeleteListenedDelay,  int libraryPageSize,  int seriesPageSize,  bool isSleepWindowOn,  (int, int,) sleepWindow,  Duration sleepTimerWindowDuration,  bool playOnStartup,  int imageResolutionGridView,  int imageResolutionListView,  double imageMaxSize,  double stackedImagesCardMaxWidth,  double listViewImageSize,  bool showNavbarAlways,  bool offlineMode,  String? defaultDownloadsLocationAudiobooks,  String? defaultDownloadsLocationPodcasts,  bool useWavySlider,  bool isEqualizerEnabled,  String equalizerPresetId,  double loudnessGainDb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.userId,_that.currentLibrary,_that.navTargets,_that.hiddenNavTargets,_that.libraryDisplayMode,_that.collapseSeries,_that.seriesDisplayMode,_that.authorDisplayMode,_that.startupNav,_that.navLabelBehavior,_that.dateTimeFormat,_that.fontFamily,_that.fontScale,_that.skipForward,_that.skipBackward,_that.speed,_that.stackedImagesVisible,_that.historyLimit,_that.downloadOnUnmeteredOnly,_that.showChapterPositionInHistory,_that.useBinaryBytes,_that.minBufferDuration,_that.marqueeSpeed,_that.rememberSort,_that.librarySortAscending,_that.authorSortAscending,_that.seriesSortAscending,_that.downloadSortAscending,_that.audiobookSortValue,_that.podcastSortValue,_that.authorSortValue,_that.seriesSortValue,_that.downloadSortValue,_that.fadeOnSleep,_that.fadeOnSleepDuration,_that.fadeOnSleepMinVolume,_that.pinnedPlayerActions,_that.scrollThumbVisibility,_that.scrollThumbDuration,_that.scrollThumbHeight,_that.scrollThumbWidth,_that.showMiniPlayerSeekButtons,_that.playerBackgroundTheme,_that.playbackControlsLayout,_that.showChapterProgressSlider,_that.showCoverInFullPlayer,_that.scaleTimeBySpeed,_that.osNotificationCanSeek,_that.osNotificationCanSkip,_that.osNotificationCanSkipChapter,_that.osNotificationCanStop,_that.osNotificationCanSpeed,_that.hardwareClickToSkipChapters,_that.interruptionSkipBackward,_that.interruptionLongSkipThreshold,_that.interruptionLongSkipBackward,_that.progressEndLabel,_that.miniplayerSubtitleMode,_that.homeShelves,_that.shakeDuringSleepTimer,_that.shakeSleepTimerAddMinutes,_that.shakeSensitivity,_that.useNowPlayingTheme,_that.parallelDownloads,_that.autoDeleteListenedDownloads,_that.autoDeleteListenedDelay,_that.libraryPageSize,_that.seriesPageSize,_that.isSleepWindowOn,_that.sleepWindow,_that.sleepTimerWindowDuration,_that.playOnStartup,_that.imageResolutionGridView,_that.imageResolutionListView,_that.imageMaxSize,_that.stackedImagesCardMaxWidth,_that.listViewImageSize,_that.showNavbarAlways,_that.offlineMode,_that.defaultDownloadsLocationAudiobooks,_that.defaultDownloadsLocationPodcasts,_that.useWavySlider,_that.isEqualizerEnabled,_that.equalizerPresetId,_that.loudnessGainDb);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@noCodeGen  String userId,  Library? currentLibrary,  List<NavTarget> navTargets,  List<NavTarget> hiddenNavTargets,  DisplayMode libraryDisplayMode,  bool collapseSeries,  DisplayMode seriesDisplayMode,  DisplayMode authorDisplayMode,  NavTarget startupNav,  NavigationDestinationLabelBehavior navLabelBehavior,  String dateTimeFormat,  String fontFamily,  double fontScale,  Duration skipForward,  Duration skipBackward,  double speed,  int stackedImagesVisible,  int historyLimit,  bool downloadOnUnmeteredOnly,  bool showChapterPositionInHistory,  bool useBinaryBytes,  Duration minBufferDuration,  double marqueeSpeed,  bool rememberSort,  bool librarySortAscending,  bool authorSortAscending,  bool seriesSortAscending,  bool downloadSortAscending,  AudiobookSort audiobookSortValue,  PodcastSort podcastSortValue,  AuthorSort authorSortValue,  SeriesSort seriesSortValue,  DownloadSort downloadSortValue,  bool fadeOnSleep,  Duration fadeOnSleepDuration,  double fadeOnSleepMinVolume,  List<FullPlayerActions> pinnedPlayerActions,  bool scrollThumbVisibility,  Duration scrollThumbDuration,  double scrollThumbHeight,  double scrollThumbWidth,  bool showMiniPlayerSeekButtons,  PlayerBackgroundTheme playerBackgroundTheme,  PlaybackControlsLayout playbackControlsLayout,  bool showChapterProgressSlider,  bool showCoverInFullPlayer,  bool scaleTimeBySpeed,  bool osNotificationCanSeek,  bool osNotificationCanSkip,  bool osNotificationCanSkipChapter,  bool osNotificationCanStop,  bool osNotificationCanSpeed,  bool hardwareClickToSkipChapters,  Duration interruptionSkipBackward,  Duration interruptionLongSkipThreshold,  Duration interruptionLongSkipBackward,  ProgressEndLabel progressEndLabel,  MiniplayerSubtitleMode miniplayerSubtitleMode,  List<ShelfIdentity> homeShelves,  ShakeDuringSleepTimerAction shakeDuringSleepTimer,  int shakeSleepTimerAddMinutes,  ShakeSensitivity shakeSensitivity,  bool useNowPlayingTheme,  int parallelDownloads,  bool autoDeleteListenedDownloads,  Duration autoDeleteListenedDelay,  int libraryPageSize,  int seriesPageSize,  bool isSleepWindowOn,  (int, int,) sleepWindow,  Duration sleepTimerWindowDuration,  bool playOnStartup,  int imageResolutionGridView,  int imageResolutionListView,  double imageMaxSize,  double stackedImagesCardMaxWidth,  double listViewImageSize,  bool showNavbarAlways,  bool offlineMode,  String? defaultDownloadsLocationAudiobooks,  String? defaultDownloadsLocationPodcasts,  bool useWavySlider,  bool isEqualizerEnabled,  String equalizerPresetId,  double loudnessGainDb)  $default,) {final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that.userId,_that.currentLibrary,_that.navTargets,_that.hiddenNavTargets,_that.libraryDisplayMode,_that.collapseSeries,_that.seriesDisplayMode,_that.authorDisplayMode,_that.startupNav,_that.navLabelBehavior,_that.dateTimeFormat,_that.fontFamily,_that.fontScale,_that.skipForward,_that.skipBackward,_that.speed,_that.stackedImagesVisible,_that.historyLimit,_that.downloadOnUnmeteredOnly,_that.showChapterPositionInHistory,_that.useBinaryBytes,_that.minBufferDuration,_that.marqueeSpeed,_that.rememberSort,_that.librarySortAscending,_that.authorSortAscending,_that.seriesSortAscending,_that.downloadSortAscending,_that.audiobookSortValue,_that.podcastSortValue,_that.authorSortValue,_that.seriesSortValue,_that.downloadSortValue,_that.fadeOnSleep,_that.fadeOnSleepDuration,_that.fadeOnSleepMinVolume,_that.pinnedPlayerActions,_that.scrollThumbVisibility,_that.scrollThumbDuration,_that.scrollThumbHeight,_that.scrollThumbWidth,_that.showMiniPlayerSeekButtons,_that.playerBackgroundTheme,_that.playbackControlsLayout,_that.showChapterProgressSlider,_that.showCoverInFullPlayer,_that.scaleTimeBySpeed,_that.osNotificationCanSeek,_that.osNotificationCanSkip,_that.osNotificationCanSkipChapter,_that.osNotificationCanStop,_that.osNotificationCanSpeed,_that.hardwareClickToSkipChapters,_that.interruptionSkipBackward,_that.interruptionLongSkipThreshold,_that.interruptionLongSkipBackward,_that.progressEndLabel,_that.miniplayerSubtitleMode,_that.homeShelves,_that.shakeDuringSleepTimer,_that.shakeSleepTimerAddMinutes,_that.shakeSensitivity,_that.useNowPlayingTheme,_that.parallelDownloads,_that.autoDeleteListenedDownloads,_that.autoDeleteListenedDelay,_that.libraryPageSize,_that.seriesPageSize,_that.isSleepWindowOn,_that.sleepWindow,_that.sleepTimerWindowDuration,_that.playOnStartup,_that.imageResolutionGridView,_that.imageResolutionListView,_that.imageMaxSize,_that.stackedImagesCardMaxWidth,_that.listViewImageSize,_that.showNavbarAlways,_that.offlineMode,_that.defaultDownloadsLocationAudiobooks,_that.defaultDownloadsLocationPodcasts,_that.useWavySlider,_that.isEqualizerEnabled,_that.equalizerPresetId,_that.loudnessGainDb);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@noCodeGen  String userId,  Library? currentLibrary,  List<NavTarget> navTargets,  List<NavTarget> hiddenNavTargets,  DisplayMode libraryDisplayMode,  bool collapseSeries,  DisplayMode seriesDisplayMode,  DisplayMode authorDisplayMode,  NavTarget startupNav,  NavigationDestinationLabelBehavior navLabelBehavior,  String dateTimeFormat,  String fontFamily,  double fontScale,  Duration skipForward,  Duration skipBackward,  double speed,  int stackedImagesVisible,  int historyLimit,  bool downloadOnUnmeteredOnly,  bool showChapterPositionInHistory,  bool useBinaryBytes,  Duration minBufferDuration,  double marqueeSpeed,  bool rememberSort,  bool librarySortAscending,  bool authorSortAscending,  bool seriesSortAscending,  bool downloadSortAscending,  AudiobookSort audiobookSortValue,  PodcastSort podcastSortValue,  AuthorSort authorSortValue,  SeriesSort seriesSortValue,  DownloadSort downloadSortValue,  bool fadeOnSleep,  Duration fadeOnSleepDuration,  double fadeOnSleepMinVolume,  List<FullPlayerActions> pinnedPlayerActions,  bool scrollThumbVisibility,  Duration scrollThumbDuration,  double scrollThumbHeight,  double scrollThumbWidth,  bool showMiniPlayerSeekButtons,  PlayerBackgroundTheme playerBackgroundTheme,  PlaybackControlsLayout playbackControlsLayout,  bool showChapterProgressSlider,  bool showCoverInFullPlayer,  bool scaleTimeBySpeed,  bool osNotificationCanSeek,  bool osNotificationCanSkip,  bool osNotificationCanSkipChapter,  bool osNotificationCanStop,  bool osNotificationCanSpeed,  bool hardwareClickToSkipChapters,  Duration interruptionSkipBackward,  Duration interruptionLongSkipThreshold,  Duration interruptionLongSkipBackward,  ProgressEndLabel progressEndLabel,  MiniplayerSubtitleMode miniplayerSubtitleMode,  List<ShelfIdentity> homeShelves,  ShakeDuringSleepTimerAction shakeDuringSleepTimer,  int shakeSleepTimerAddMinutes,  ShakeSensitivity shakeSensitivity,  bool useNowPlayingTheme,  int parallelDownloads,  bool autoDeleteListenedDownloads,  Duration autoDeleteListenedDelay,  int libraryPageSize,  int seriesPageSize,  bool isSleepWindowOn,  (int, int,) sleepWindow,  Duration sleepTimerWindowDuration,  bool playOnStartup,  int imageResolutionGridView,  int imageResolutionListView,  double imageMaxSize,  double stackedImagesCardMaxWidth,  double listViewImageSize,  bool showNavbarAlways,  bool offlineMode,  String? defaultDownloadsLocationAudiobooks,  String? defaultDownloadsLocationPodcasts,  bool useWavySlider,  bool isEqualizerEnabled,  String equalizerPresetId,  double loudnessGainDb)?  $default,) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.userId,_that.currentLibrary,_that.navTargets,_that.hiddenNavTargets,_that.libraryDisplayMode,_that.collapseSeries,_that.seriesDisplayMode,_that.authorDisplayMode,_that.startupNav,_that.navLabelBehavior,_that.dateTimeFormat,_that.fontFamily,_that.fontScale,_that.skipForward,_that.skipBackward,_that.speed,_that.stackedImagesVisible,_that.historyLimit,_that.downloadOnUnmeteredOnly,_that.showChapterPositionInHistory,_that.useBinaryBytes,_that.minBufferDuration,_that.marqueeSpeed,_that.rememberSort,_that.librarySortAscending,_that.authorSortAscending,_that.seriesSortAscending,_that.downloadSortAscending,_that.audiobookSortValue,_that.podcastSortValue,_that.authorSortValue,_that.seriesSortValue,_that.downloadSortValue,_that.fadeOnSleep,_that.fadeOnSleepDuration,_that.fadeOnSleepMinVolume,_that.pinnedPlayerActions,_that.scrollThumbVisibility,_that.scrollThumbDuration,_that.scrollThumbHeight,_that.scrollThumbWidth,_that.showMiniPlayerSeekButtons,_that.playerBackgroundTheme,_that.playbackControlsLayout,_that.showChapterProgressSlider,_that.showCoverInFullPlayer,_that.scaleTimeBySpeed,_that.osNotificationCanSeek,_that.osNotificationCanSkip,_that.osNotificationCanSkipChapter,_that.osNotificationCanStop,_that.osNotificationCanSpeed,_that.hardwareClickToSkipChapters,_that.interruptionSkipBackward,_that.interruptionLongSkipThreshold,_that.interruptionLongSkipBackward,_that.progressEndLabel,_that.miniplayerSubtitleMode,_that.homeShelves,_that.shakeDuringSleepTimer,_that.shakeSleepTimerAddMinutes,_that.shakeSensitivity,_that.useNowPlayingTheme,_that.parallelDownloads,_that.autoDeleteListenedDownloads,_that.autoDeleteListenedDelay,_that.libraryPageSize,_that.seriesPageSize,_that.isSleepWindowOn,_that.sleepWindow,_that.sleepTimerWindowDuration,_that.playOnStartup,_that.imageResolutionGridView,_that.imageResolutionListView,_that.imageMaxSize,_that.stackedImagesCardMaxWidth,_that.listViewImageSize,_that.showNavbarAlways,_that.offlineMode,_that.defaultDownloadsLocationAudiobooks,_that.defaultDownloadsLocationPodcasts,_that.useWavySlider,_that.isEqualizerEnabled,_that.equalizerPresetId,_that.loudnessGainDb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSettings implements UserSettings {
  const _UserSettings({@noCodeGen required this.userId, this.currentLibrary = DefaultUserSettings.currentLibrary,  List<NavTarget> navTargets = DefaultUserSettings.navTargets,  List<NavTarget> hiddenNavTargets = DefaultUserSettings.hiddenNavTargets, this.libraryDisplayMode = DefaultUserSettings.libraryDisplayMode, this.collapseSeries = DefaultUserSettings.collapseSeries, this.seriesDisplayMode = DefaultUserSettings.seriesDisplayMode, this.authorDisplayMode = DefaultUserSettings.authorDisplayMode, this.startupNav = DefaultUserSettings.startupNav, this.navLabelBehavior = DefaultUserSettings.navLabelBehavior, this.dateTimeFormat = DefaultUserSettings.dateTimeFormat, this.fontFamily = DefaultUserSettings.fontFamily, this.fontScale = DefaultUserSettings.fontScale, this.skipForward = DefaultUserSettings.skipForward, this.skipBackward = DefaultUserSettings.skipBackward, this.speed = DefaultUserSettings.speed, this.stackedImagesVisible = DefaultUserSettings.stackedImagesVisible, this.historyLimit = DefaultUserSettings.historyLimit, this.downloadOnUnmeteredOnly = DefaultUserSettings.downloadOnUnmeteredOnly, this.showChapterPositionInHistory = DefaultUserSettings.showChapterPositionInHistory, this.useBinaryBytes = DefaultUserSettings.useBinaryBytes, this.minBufferDuration = DefaultUserSettings.minBufferDuration, this.marqueeSpeed = DefaultUserSettings.marqueeSpeed, this.rememberSort = DefaultUserSettings.rememberSort, this.librarySortAscending = DefaultUserSettings.librarySortAscending, this.authorSortAscending = DefaultUserSettings.authorSortAscending, this.seriesSortAscending = DefaultUserSettings.seriesSortAscending, this.downloadSortAscending = DefaultUserSettings.downloadSortAscending, this.audiobookSortValue = DefaultUserSettings.audiobookSortValue, this.podcastSortValue = DefaultUserSettings.podcastSortValue, this.authorSortValue = DefaultUserSettings.authorSortValue, this.seriesSortValue = DefaultUserSettings.seriesSortValue, this.downloadSortValue = DefaultUserSettings.downloadSortValue, this.fadeOnSleep = DefaultUserSettings.fadeOnSleep, this.fadeOnSleepDuration = DefaultUserSettings.fadeOnSleepDuration, this.fadeOnSleepMinVolume = DefaultUserSettings.fadeOnSleepMinVolume,  List<FullPlayerActions> pinnedPlayerActions = DefaultUserSettings.pinnedPlayerActions, this.scrollThumbVisibility = DefaultUserSettings.scrollThumbVisibility, this.scrollThumbDuration = DefaultUserSettings.scrollThumbDuration, this.scrollThumbHeight = DefaultUserSettings.scrollThumbHeight, this.scrollThumbWidth = DefaultUserSettings.scrollThumbWidth, this.showMiniPlayerSeekButtons = DefaultUserSettings.showMiniPlayerSeekButtons, this.playerBackgroundTheme = DefaultUserSettings.playerBackgroundTheme, this.playbackControlsLayout = DefaultUserSettings.playbackControlsLayout, this.showChapterProgressSlider = DefaultUserSettings.showChapterProgressSlider, this.showCoverInFullPlayer = DefaultUserSettings.showCoverInFullPlayer, this.scaleTimeBySpeed = DefaultUserSettings.scaleTimeBySpeed, this.osNotificationCanSeek = DefaultUserSettings.osNotificationCanSeek, this.osNotificationCanSkip = DefaultUserSettings.osNotificationCanSkip, this.osNotificationCanSkipChapter = DefaultUserSettings.osNotificationCanSkipChapter, this.osNotificationCanStop = DefaultUserSettings.osNotificationCanStop, this.osNotificationCanSpeed = DefaultUserSettings.osNotificationCanSpeed, this.hardwareClickToSkipChapters = DefaultUserSettings.hardwareClickToSkipChapters, this.interruptionSkipBackward = DefaultUserSettings.interruptionSkipBackward, this.interruptionLongSkipThreshold = DefaultUserSettings.interruptionLongSkipThreshold, this.interruptionLongSkipBackward = DefaultUserSettings.interruptionLongSkipBackward, this.progressEndLabel = DefaultUserSettings.progressEndLabel, this.miniplayerSubtitleMode = DefaultUserSettings.miniplayerSubtitleMode,  List<ShelfIdentity> homeShelves = DefaultUserSettings.homeShelves, this.shakeDuringSleepTimer = DefaultUserSettings.shakeDuringSleepTimer, this.shakeSleepTimerAddMinutes = DefaultUserSettings.shakeSleepTimerAddMinutes, this.shakeSensitivity = DefaultUserSettings.shakeSensitivity, this.useNowPlayingTheme = DefaultUserSettings.useNowPlayingTheme, this.parallelDownloads = DefaultUserSettings.parallelDownloads, this.autoDeleteListenedDownloads = DefaultUserSettings.autoDeleteListenedDownloads, this.autoDeleteListenedDelay = DefaultUserSettings.autoDeleteListenedDelay, this.libraryPageSize = DefaultUserSettings.libraryPageSize, this.seriesPageSize = DefaultUserSettings.seriesPageSize, this.isSleepWindowOn = DefaultUserSettings.isSleepWindowOn, this.sleepWindow = DefaultUserSettings.sleepWindow, this.sleepTimerWindowDuration = DefaultUserSettings.sleepTimerWindowDuration, this.playOnStartup = DefaultUserSettings.playOnStartup, this.imageResolutionGridView = DefaultUserSettings.imageResolutionGridView, this.imageResolutionListView = DefaultUserSettings.imageResolutionListView, this.imageMaxSize = DefaultUserSettings.imageMaxSize, this.stackedImagesCardMaxWidth = DefaultUserSettings.stackedImagesCardMaxWidth, this.listViewImageSize = DefaultUserSettings.listViewImageSize, this.showNavbarAlways = DefaultUserSettings.showNavbarAlways, this.offlineMode = DefaultUserSettings.offlineMode, this.defaultDownloadsLocationAudiobooks, this.defaultDownloadsLocationPodcasts, this.useWavySlider = DefaultUserSettings.useWavySlider, this.isEqualizerEnabled = DefaultUserSettings.isEqualizerEnabled, this.equalizerPresetId = DefaultUserSettings.equalizerPresetId, this.loudnessGainDb = DefaultUserSettings.loudnessGainDb}): _navTargets = navTargets,_hiddenNavTargets = hiddenNavTargets,_pinnedPlayerActions = pinnedPlayerActions,_homeShelves = homeShelves;
  factory _UserSettings.fromJson(Map<String, dynamic> json) => _$UserSettingsFromJson(json);

@override@noCodeGen final  String userId;
@override@JsonKey() final  Library? currentLibrary;
 final  List<NavTarget> _navTargets;
@override@JsonKey() List<NavTarget> get navTargets {
  if (_navTargets is EqualUnmodifiableListView) return _navTargets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_navTargets);
}

 final  List<NavTarget> _hiddenNavTargets;
@override@JsonKey() List<NavTarget> get hiddenNavTargets {
  if (_hiddenNavTargets is EqualUnmodifiableListView) return _hiddenNavTargets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hiddenNavTargets);
}

@override@JsonKey() final  DisplayMode libraryDisplayMode;
@override@JsonKey() final  bool collapseSeries;
@override@JsonKey() final  DisplayMode seriesDisplayMode;
@override@JsonKey() final  DisplayMode authorDisplayMode;
@override@JsonKey() final  NavTarget startupNav;
@override@JsonKey() final  NavigationDestinationLabelBehavior navLabelBehavior;
@override@JsonKey() final  String dateTimeFormat;
@override@JsonKey() final  String fontFamily;
@override@JsonKey() final  double fontScale;
@override@JsonKey() final  Duration skipForward;
@override@JsonKey() final  Duration skipBackward;
@override@JsonKey() final  double speed;
@override@JsonKey() final  int stackedImagesVisible;
@override@JsonKey() final  int historyLimit;
@override@JsonKey() final  bool downloadOnUnmeteredOnly;
@override@JsonKey() final  bool showChapterPositionInHistory;
@override@JsonKey() final  bool useBinaryBytes;
@override@JsonKey() final  Duration minBufferDuration;
@override@JsonKey() final  double marqueeSpeed;
@override@JsonKey() final  bool rememberSort;
@override@JsonKey() final  bool librarySortAscending;
@override@JsonKey() final  bool authorSortAscending;
@override@JsonKey() final  bool seriesSortAscending;
@override@JsonKey() final  bool downloadSortAscending;
@override@JsonKey() final  AudiobookSort audiobookSortValue;
@override@JsonKey() final  PodcastSort podcastSortValue;
@override@JsonKey() final  AuthorSort authorSortValue;
@override@JsonKey() final  SeriesSort seriesSortValue;
@override@JsonKey() final  DownloadSort downloadSortValue;
@override@JsonKey() final  bool fadeOnSleep;
@override@JsonKey() final  Duration fadeOnSleepDuration;
@override@JsonKey() final  double fadeOnSleepMinVolume;
 final  List<FullPlayerActions> _pinnedPlayerActions;
@override@JsonKey() List<FullPlayerActions> get pinnedPlayerActions {
  if (_pinnedPlayerActions is EqualUnmodifiableListView) return _pinnedPlayerActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pinnedPlayerActions);
}

@override@JsonKey() final  bool scrollThumbVisibility;
@override@JsonKey() final  Duration scrollThumbDuration;
@override@JsonKey() final  double scrollThumbHeight;
@override@JsonKey() final  double scrollThumbWidth;
@override@JsonKey() final  bool showMiniPlayerSeekButtons;
@override@JsonKey() final  PlayerBackgroundTheme playerBackgroundTheme;
@override@JsonKey() final  PlaybackControlsLayout playbackControlsLayout;
@override@JsonKey() final  bool showChapterProgressSlider;
@override@JsonKey() final  bool showCoverInFullPlayer;
@override@JsonKey() final  bool scaleTimeBySpeed;
@override@JsonKey() final  bool osNotificationCanSeek;
@override@JsonKey() final  bool osNotificationCanSkip;
@override@JsonKey() final  bool osNotificationCanSkipChapter;
@override@JsonKey() final  bool osNotificationCanStop;
@override@JsonKey() final  bool osNotificationCanSpeed;
@override@JsonKey() final  bool hardwareClickToSkipChapters;
@override@JsonKey() final  Duration interruptionSkipBackward;
@override@JsonKey() final  Duration interruptionLongSkipThreshold;
@override@JsonKey() final  Duration interruptionLongSkipBackward;
@override@JsonKey() final  ProgressEndLabel progressEndLabel;
@override@JsonKey() final  MiniplayerSubtitleMode miniplayerSubtitleMode;
 final  List<ShelfIdentity> _homeShelves;
@override@JsonKey() List<ShelfIdentity> get homeShelves {
  if (_homeShelves is EqualUnmodifiableListView) return _homeShelves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_homeShelves);
}

@override@JsonKey() final  ShakeDuringSleepTimerAction shakeDuringSleepTimer;
@override@JsonKey() final  int shakeSleepTimerAddMinutes;
@override@JsonKey() final  ShakeSensitivity shakeSensitivity;
@override@JsonKey() final  bool useNowPlayingTheme;
@override@JsonKey() final  int parallelDownloads;
@override@JsonKey() final  bool autoDeleteListenedDownloads;
@override@JsonKey() final  Duration autoDeleteListenedDelay;
@override@JsonKey() final  int libraryPageSize;
@override@JsonKey() final  int seriesPageSize;
@override@JsonKey() final  bool isSleepWindowOn;
@override@JsonKey() final  (int, int,) sleepWindow;
@override@JsonKey() final  Duration sleepTimerWindowDuration;
@override@JsonKey() final  bool playOnStartup;
@override@JsonKey() final  int imageResolutionGridView;
@override@JsonKey() final  int imageResolutionListView;
@override@JsonKey() final  double imageMaxSize;
@override@JsonKey() final  double stackedImagesCardMaxWidth;
@override@JsonKey() final  double listViewImageSize;
@override@JsonKey() final  bool showNavbarAlways;
@override@JsonKey() final  bool offlineMode;
@override final  String? defaultDownloadsLocationAudiobooks;
@override final  String? defaultDownloadsLocationPodcasts;
@override@JsonKey() final  bool useWavySlider;
@override@JsonKey() final  bool isEqualizerEnabled;
@override@JsonKey() final  String equalizerPresetId;
@override@JsonKey() final  double loudnessGainDb;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingsCopyWith<_UserSettings> get copyWith => __$UserSettingsCopyWithImpl<_UserSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSettings&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.currentLibrary, currentLibrary) || other.currentLibrary == currentLibrary)&&const DeepCollectionEquality().equals(other.navTargets, _navTargets)&&const DeepCollectionEquality().equals(other.hiddenNavTargets, _hiddenNavTargets)&&(identical(other.libraryDisplayMode, libraryDisplayMode) || other.libraryDisplayMode == libraryDisplayMode)&&(identical(other.collapseSeries, collapseSeries) || other.collapseSeries == collapseSeries)&&(identical(other.seriesDisplayMode, seriesDisplayMode) || other.seriesDisplayMode == seriesDisplayMode)&&(identical(other.authorDisplayMode, authorDisplayMode) || other.authorDisplayMode == authorDisplayMode)&&(identical(other.startupNav, startupNav) || other.startupNav == startupNav)&&(identical(other.navLabelBehavior, navLabelBehavior) || other.navLabelBehavior == navLabelBehavior)&&(identical(other.dateTimeFormat, dateTimeFormat) || other.dateTimeFormat == dateTimeFormat)&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&(identical(other.fontScale, fontScale) || other.fontScale == fontScale)&&(identical(other.skipForward, skipForward) || other.skipForward == skipForward)&&(identical(other.skipBackward, skipBackward) || other.skipBackward == skipBackward)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.stackedImagesVisible, stackedImagesVisible) || other.stackedImagesVisible == stackedImagesVisible)&&(identical(other.historyLimit, historyLimit) || other.historyLimit == historyLimit)&&(identical(other.downloadOnUnmeteredOnly, downloadOnUnmeteredOnly) || other.downloadOnUnmeteredOnly == downloadOnUnmeteredOnly)&&(identical(other.showChapterPositionInHistory, showChapterPositionInHistory) || other.showChapterPositionInHistory == showChapterPositionInHistory)&&(identical(other.useBinaryBytes, useBinaryBytes) || other.useBinaryBytes == useBinaryBytes)&&(identical(other.minBufferDuration, minBufferDuration) || other.minBufferDuration == minBufferDuration)&&(identical(other.marqueeSpeed, marqueeSpeed) || other.marqueeSpeed == marqueeSpeed)&&(identical(other.rememberSort, rememberSort) || other.rememberSort == rememberSort)&&(identical(other.librarySortAscending, librarySortAscending) || other.librarySortAscending == librarySortAscending)&&(identical(other.authorSortAscending, authorSortAscending) || other.authorSortAscending == authorSortAscending)&&(identical(other.seriesSortAscending, seriesSortAscending) || other.seriesSortAscending == seriesSortAscending)&&(identical(other.downloadSortAscending, downloadSortAscending) || other.downloadSortAscending == downloadSortAscending)&&(identical(other.audiobookSortValue, audiobookSortValue) || other.audiobookSortValue == audiobookSortValue)&&(identical(other.podcastSortValue, podcastSortValue) || other.podcastSortValue == podcastSortValue)&&(identical(other.authorSortValue, authorSortValue) || other.authorSortValue == authorSortValue)&&(identical(other.seriesSortValue, seriesSortValue) || other.seriesSortValue == seriesSortValue)&&(identical(other.downloadSortValue, downloadSortValue) || other.downloadSortValue == downloadSortValue)&&(identical(other.fadeOnSleep, fadeOnSleep) || other.fadeOnSleep == fadeOnSleep)&&(identical(other.fadeOnSleepDuration, fadeOnSleepDuration) || other.fadeOnSleepDuration == fadeOnSleepDuration)&&(identical(other.fadeOnSleepMinVolume, fadeOnSleepMinVolume) || other.fadeOnSleepMinVolume == fadeOnSleepMinVolume)&&const DeepCollectionEquality().equals(other.pinnedPlayerActions, _pinnedPlayerActions)&&(identical(other.scrollThumbVisibility, scrollThumbVisibility) || other.scrollThumbVisibility == scrollThumbVisibility)&&(identical(other.scrollThumbDuration, scrollThumbDuration) || other.scrollThumbDuration == scrollThumbDuration)&&(identical(other.scrollThumbHeight, scrollThumbHeight) || other.scrollThumbHeight == scrollThumbHeight)&&(identical(other.scrollThumbWidth, scrollThumbWidth) || other.scrollThumbWidth == scrollThumbWidth)&&(identical(other.showMiniPlayerSeekButtons, showMiniPlayerSeekButtons) || other.showMiniPlayerSeekButtons == showMiniPlayerSeekButtons)&&(identical(other.playerBackgroundTheme, playerBackgroundTheme) || other.playerBackgroundTheme == playerBackgroundTheme)&&(identical(other.playbackControlsLayout, playbackControlsLayout) || other.playbackControlsLayout == playbackControlsLayout)&&(identical(other.showChapterProgressSlider, showChapterProgressSlider) || other.showChapterProgressSlider == showChapterProgressSlider)&&(identical(other.showCoverInFullPlayer, showCoverInFullPlayer) || other.showCoverInFullPlayer == showCoverInFullPlayer)&&(identical(other.scaleTimeBySpeed, scaleTimeBySpeed) || other.scaleTimeBySpeed == scaleTimeBySpeed)&&(identical(other.osNotificationCanSeek, osNotificationCanSeek) || other.osNotificationCanSeek == osNotificationCanSeek)&&(identical(other.osNotificationCanSkip, osNotificationCanSkip) || other.osNotificationCanSkip == osNotificationCanSkip)&&(identical(other.osNotificationCanSkipChapter, osNotificationCanSkipChapter) || other.osNotificationCanSkipChapter == osNotificationCanSkipChapter)&&(identical(other.osNotificationCanStop, osNotificationCanStop) || other.osNotificationCanStop == osNotificationCanStop)&&(identical(other.osNotificationCanSpeed, osNotificationCanSpeed) || other.osNotificationCanSpeed == osNotificationCanSpeed)&&(identical(other.hardwareClickToSkipChapters, hardwareClickToSkipChapters) || other.hardwareClickToSkipChapters == hardwareClickToSkipChapters)&&(identical(other.interruptionSkipBackward, interruptionSkipBackward) || other.interruptionSkipBackward == interruptionSkipBackward)&&(identical(other.interruptionLongSkipThreshold, interruptionLongSkipThreshold) || other.interruptionLongSkipThreshold == interruptionLongSkipThreshold)&&(identical(other.interruptionLongSkipBackward, interruptionLongSkipBackward) || other.interruptionLongSkipBackward == interruptionLongSkipBackward)&&(identical(other.progressEndLabel, progressEndLabel) || other.progressEndLabel == progressEndLabel)&&(identical(other.miniplayerSubtitleMode, miniplayerSubtitleMode) || other.miniplayerSubtitleMode == miniplayerSubtitleMode)&&const DeepCollectionEquality().equals(other.homeShelves, _homeShelves)&&(identical(other.shakeDuringSleepTimer, shakeDuringSleepTimer) || other.shakeDuringSleepTimer == shakeDuringSleepTimer)&&(identical(other.shakeSleepTimerAddMinutes, shakeSleepTimerAddMinutes) || other.shakeSleepTimerAddMinutes == shakeSleepTimerAddMinutes)&&(identical(other.shakeSensitivity, shakeSensitivity) || other.shakeSensitivity == shakeSensitivity)&&(identical(other.useNowPlayingTheme, useNowPlayingTheme) || other.useNowPlayingTheme == useNowPlayingTheme)&&(identical(other.parallelDownloads, parallelDownloads) || other.parallelDownloads == parallelDownloads)&&(identical(other.autoDeleteListenedDownloads, autoDeleteListenedDownloads) || other.autoDeleteListenedDownloads == autoDeleteListenedDownloads)&&(identical(other.autoDeleteListenedDelay, autoDeleteListenedDelay) || other.autoDeleteListenedDelay == autoDeleteListenedDelay)&&(identical(other.libraryPageSize, libraryPageSize) || other.libraryPageSize == libraryPageSize)&&(identical(other.seriesPageSize, seriesPageSize) || other.seriesPageSize == seriesPageSize)&&(identical(other.isSleepWindowOn, isSleepWindowOn) || other.isSleepWindowOn == isSleepWindowOn)&&(identical(other.sleepWindow, sleepWindow) || other.sleepWindow == sleepWindow)&&(identical(other.sleepTimerWindowDuration, sleepTimerWindowDuration) || other.sleepTimerWindowDuration == sleepTimerWindowDuration)&&(identical(other.playOnStartup, playOnStartup) || other.playOnStartup == playOnStartup)&&(identical(other.imageResolutionGridView, imageResolutionGridView) || other.imageResolutionGridView == imageResolutionGridView)&&(identical(other.imageResolutionListView, imageResolutionListView) || other.imageResolutionListView == imageResolutionListView)&&(identical(other.imageMaxSize, imageMaxSize) || other.imageMaxSize == imageMaxSize)&&(identical(other.stackedImagesCardMaxWidth, stackedImagesCardMaxWidth) || other.stackedImagesCardMaxWidth == stackedImagesCardMaxWidth)&&(identical(other.listViewImageSize, listViewImageSize) || other.listViewImageSize == listViewImageSize)&&(identical(other.showNavbarAlways, showNavbarAlways) || other.showNavbarAlways == showNavbarAlways)&&(identical(other.offlineMode, offlineMode) || other.offlineMode == offlineMode)&&(identical(other.defaultDownloadsLocationAudiobooks, defaultDownloadsLocationAudiobooks) || other.defaultDownloadsLocationAudiobooks == defaultDownloadsLocationAudiobooks)&&(identical(other.defaultDownloadsLocationPodcasts, defaultDownloadsLocationPodcasts) || other.defaultDownloadsLocationPodcasts == defaultDownloadsLocationPodcasts)&&(identical(other.useWavySlider, useWavySlider) || other.useWavySlider == useWavySlider)&&(identical(other.isEqualizerEnabled, isEqualizerEnabled) || other.isEqualizerEnabled == isEqualizerEnabled)&&(identical(other.equalizerPresetId, equalizerPresetId) || other.equalizerPresetId == equalizerPresetId)&&(identical(other.loudnessGainDb, loudnessGainDb) || other.loudnessGainDb == loudnessGainDb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,userId,currentLibrary,const DeepCollectionEquality().hash(_navTargets),const DeepCollectionEquality().hash(_hiddenNavTargets),libraryDisplayMode,collapseSeries,seriesDisplayMode,authorDisplayMode,startupNav,navLabelBehavior,dateTimeFormat,fontFamily,fontScale,skipForward,skipBackward,speed,stackedImagesVisible,historyLimit,downloadOnUnmeteredOnly,showChapterPositionInHistory,useBinaryBytes,minBufferDuration,marqueeSpeed,rememberSort,librarySortAscending,authorSortAscending,seriesSortAscending,downloadSortAscending,audiobookSortValue,podcastSortValue,authorSortValue,seriesSortValue,downloadSortValue,fadeOnSleep,fadeOnSleepDuration,fadeOnSleepMinVolume,const DeepCollectionEquality().hash(_pinnedPlayerActions),scrollThumbVisibility,scrollThumbDuration,scrollThumbHeight,scrollThumbWidth,showMiniPlayerSeekButtons,playerBackgroundTheme,playbackControlsLayout,showChapterProgressSlider,showCoverInFullPlayer,scaleTimeBySpeed,osNotificationCanSeek,osNotificationCanSkip,osNotificationCanSkipChapter,osNotificationCanStop,osNotificationCanSpeed,hardwareClickToSkipChapters,interruptionSkipBackward,interruptionLongSkipThreshold,interruptionLongSkipBackward,progressEndLabel,miniplayerSubtitleMode,const DeepCollectionEquality().hash(_homeShelves),shakeDuringSleepTimer,shakeSleepTimerAddMinutes,shakeSensitivity,useNowPlayingTheme,parallelDownloads,autoDeleteListenedDownloads,autoDeleteListenedDelay,libraryPageSize,seriesPageSize,isSleepWindowOn,sleepWindow,sleepTimerWindowDuration,playOnStartup,imageResolutionGridView,imageResolutionListView,imageMaxSize,stackedImagesCardMaxWidth,listViewImageSize,showNavbarAlways,offlineMode,defaultDownloadsLocationAudiobooks,defaultDownloadsLocationPodcasts,useWavySlider,isEqualizerEnabled,equalizerPresetId,loudnessGainDb]);
}

@override
String toString() {
    return 'UserSettings(userId: $userId, currentLibrary: $currentLibrary, navTargets: $navTargets, hiddenNavTargets: $hiddenNavTargets, libraryDisplayMode: $libraryDisplayMode, collapseSeries: $collapseSeries, seriesDisplayMode: $seriesDisplayMode, authorDisplayMode: $authorDisplayMode, startupNav: $startupNav, navLabelBehavior: $navLabelBehavior, dateTimeFormat: $dateTimeFormat, fontFamily: $fontFamily, fontScale: $fontScale, skipForward: $skipForward, skipBackward: $skipBackward, speed: $speed, stackedImagesVisible: $stackedImagesVisible, historyLimit: $historyLimit, downloadOnUnmeteredOnly: $downloadOnUnmeteredOnly, showChapterPositionInHistory: $showChapterPositionInHistory, useBinaryBytes: $useBinaryBytes, minBufferDuration: $minBufferDuration, marqueeSpeed: $marqueeSpeed, rememberSort: $rememberSort, librarySortAscending: $librarySortAscending, authorSortAscending: $authorSortAscending, seriesSortAscending: $seriesSortAscending, downloadSortAscending: $downloadSortAscending, audiobookSortValue: $audiobookSortValue, podcastSortValue: $podcastSortValue, authorSortValue: $authorSortValue, seriesSortValue: $seriesSortValue, downloadSortValue: $downloadSortValue, fadeOnSleep: $fadeOnSleep, fadeOnSleepDuration: $fadeOnSleepDuration, fadeOnSleepMinVolume: $fadeOnSleepMinVolume, pinnedPlayerActions: $pinnedPlayerActions, scrollThumbVisibility: $scrollThumbVisibility, scrollThumbDuration: $scrollThumbDuration, scrollThumbHeight: $scrollThumbHeight, scrollThumbWidth: $scrollThumbWidth, showMiniPlayerSeekButtons: $showMiniPlayerSeekButtons, playerBackgroundTheme: $playerBackgroundTheme, playbackControlsLayout: $playbackControlsLayout, showChapterProgressSlider: $showChapterProgressSlider, showCoverInFullPlayer: $showCoverInFullPlayer, scaleTimeBySpeed: $scaleTimeBySpeed, osNotificationCanSeek: $osNotificationCanSeek, osNotificationCanSkip: $osNotificationCanSkip, osNotificationCanSkipChapter: $osNotificationCanSkipChapter, osNotificationCanStop: $osNotificationCanStop, osNotificationCanSpeed: $osNotificationCanSpeed, hardwareClickToSkipChapters: $hardwareClickToSkipChapters, interruptionSkipBackward: $interruptionSkipBackward, interruptionLongSkipThreshold: $interruptionLongSkipThreshold, interruptionLongSkipBackward: $interruptionLongSkipBackward, progressEndLabel: $progressEndLabel, miniplayerSubtitleMode: $miniplayerSubtitleMode, homeShelves: $homeShelves, shakeDuringSleepTimer: $shakeDuringSleepTimer, shakeSleepTimerAddMinutes: $shakeSleepTimerAddMinutes, shakeSensitivity: $shakeSensitivity, useNowPlayingTheme: $useNowPlayingTheme, parallelDownloads: $parallelDownloads, autoDeleteListenedDownloads: $autoDeleteListenedDownloads, autoDeleteListenedDelay: $autoDeleteListenedDelay, libraryPageSize: $libraryPageSize, seriesPageSize: $seriesPageSize, isSleepWindowOn: $isSleepWindowOn, sleepWindow: $sleepWindow, sleepTimerWindowDuration: $sleepTimerWindowDuration, playOnStartup: $playOnStartup, imageResolutionGridView: $imageResolutionGridView, imageResolutionListView: $imageResolutionListView, imageMaxSize: $imageMaxSize, stackedImagesCardMaxWidth: $stackedImagesCardMaxWidth, listViewImageSize: $listViewImageSize, showNavbarAlways: $showNavbarAlways, offlineMode: $offlineMode, defaultDownloadsLocationAudiobooks: $defaultDownloadsLocationAudiobooks, defaultDownloadsLocationPodcasts: $defaultDownloadsLocationPodcasts, useWavySlider: $useWavySlider, isEqualizerEnabled: $isEqualizerEnabled, equalizerPresetId: $equalizerPresetId, loudnessGainDb: $loudnessGainDb)';
}


}

/// @nodoc
abstract mixin class _$UserSettingsCopyWith<$Res> implements $UserSettingsCopyWith<$Res> {
  factory _$UserSettingsCopyWith(_UserSettings value, $Res Function(_UserSettings) _then) = __$UserSettingsCopyWithImpl;
@override @useResult
$Res call({
@noCodeGen String userId, Library? currentLibrary, List<NavTarget> navTargets, List<NavTarget> hiddenNavTargets, DisplayMode libraryDisplayMode, bool collapseSeries, DisplayMode seriesDisplayMode, DisplayMode authorDisplayMode, NavTarget startupNav, NavigationDestinationLabelBehavior navLabelBehavior, String dateTimeFormat, String fontFamily, double fontScale, Duration skipForward, Duration skipBackward, double speed, int stackedImagesVisible, int historyLimit, bool downloadOnUnmeteredOnly, bool showChapterPositionInHistory, bool useBinaryBytes, Duration minBufferDuration, double marqueeSpeed, bool rememberSort, bool librarySortAscending, bool authorSortAscending, bool seriesSortAscending, bool downloadSortAscending, AudiobookSort audiobookSortValue, PodcastSort podcastSortValue, AuthorSort authorSortValue, SeriesSort seriesSortValue, DownloadSort downloadSortValue, bool fadeOnSleep, Duration fadeOnSleepDuration, double fadeOnSleepMinVolume, List<FullPlayerActions> pinnedPlayerActions, bool scrollThumbVisibility, Duration scrollThumbDuration, double scrollThumbHeight, double scrollThumbWidth, bool showMiniPlayerSeekButtons, PlayerBackgroundTheme playerBackgroundTheme, PlaybackControlsLayout playbackControlsLayout, bool showChapterProgressSlider, bool showCoverInFullPlayer, bool scaleTimeBySpeed, bool osNotificationCanSeek, bool osNotificationCanSkip, bool osNotificationCanSkipChapter, bool osNotificationCanStop, bool osNotificationCanSpeed, bool hardwareClickToSkipChapters, Duration interruptionSkipBackward, Duration interruptionLongSkipThreshold, Duration interruptionLongSkipBackward, ProgressEndLabel progressEndLabel, MiniplayerSubtitleMode miniplayerSubtitleMode, List<ShelfIdentity> homeShelves, ShakeDuringSleepTimerAction shakeDuringSleepTimer, int shakeSleepTimerAddMinutes, ShakeSensitivity shakeSensitivity, bool useNowPlayingTheme, int parallelDownloads, bool autoDeleteListenedDownloads, Duration autoDeleteListenedDelay, int libraryPageSize, int seriesPageSize, bool isSleepWindowOn, (int, int,) sleepWindow, Duration sleepTimerWindowDuration, bool playOnStartup, int imageResolutionGridView, int imageResolutionListView, double imageMaxSize, double stackedImagesCardMaxWidth, double listViewImageSize, bool showNavbarAlways, bool offlineMode, String? defaultDownloadsLocationAudiobooks, String? defaultDownloadsLocationPodcasts, bool useWavySlider, bool isEqualizerEnabled, String equalizerPresetId, double loudnessGainDb
});


@override $LibraryCopyWith<$Res>? get currentLibrary;

}
/// @nodoc
class __$UserSettingsCopyWithImpl<$Res>
    implements _$UserSettingsCopyWith<$Res> {
  __$UserSettingsCopyWithImpl(this._self, this._then);

  final _UserSettings _self;
  final $Res Function(_UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? currentLibrary = freezed,Object? navTargets = null,Object? hiddenNavTargets = null,Object? libraryDisplayMode = null,Object? collapseSeries = null,Object? seriesDisplayMode = null,Object? authorDisplayMode = null,Object? startupNav = null,Object? navLabelBehavior = null,Object? dateTimeFormat = null,Object? fontFamily = null,Object? fontScale = null,Object? skipForward = null,Object? skipBackward = null,Object? speed = null,Object? stackedImagesVisible = null,Object? historyLimit = null,Object? downloadOnUnmeteredOnly = null,Object? showChapterPositionInHistory = null,Object? useBinaryBytes = null,Object? minBufferDuration = null,Object? marqueeSpeed = null,Object? rememberSort = null,Object? librarySortAscending = null,Object? authorSortAscending = null,Object? seriesSortAscending = null,Object? downloadSortAscending = null,Object? audiobookSortValue = null,Object? podcastSortValue = null,Object? authorSortValue = null,Object? seriesSortValue = null,Object? downloadSortValue = null,Object? fadeOnSleep = null,Object? fadeOnSleepDuration = null,Object? fadeOnSleepMinVolume = null,Object? pinnedPlayerActions = null,Object? scrollThumbVisibility = null,Object? scrollThumbDuration = null,Object? scrollThumbHeight = null,Object? scrollThumbWidth = null,Object? showMiniPlayerSeekButtons = null,Object? playerBackgroundTheme = null,Object? playbackControlsLayout = null,Object? showChapterProgressSlider = null,Object? showCoverInFullPlayer = null,Object? scaleTimeBySpeed = null,Object? osNotificationCanSeek = null,Object? osNotificationCanSkip = null,Object? osNotificationCanSkipChapter = null,Object? osNotificationCanStop = null,Object? osNotificationCanSpeed = null,Object? hardwareClickToSkipChapters = null,Object? interruptionSkipBackward = null,Object? interruptionLongSkipThreshold = null,Object? interruptionLongSkipBackward = null,Object? progressEndLabel = null,Object? miniplayerSubtitleMode = null,Object? homeShelves = null,Object? shakeDuringSleepTimer = null,Object? shakeSleepTimerAddMinutes = null,Object? shakeSensitivity = null,Object? useNowPlayingTheme = null,Object? parallelDownloads = null,Object? autoDeleteListenedDownloads = null,Object? autoDeleteListenedDelay = null,Object? libraryPageSize = null,Object? seriesPageSize = null,Object? isSleepWindowOn = null,Object? sleepWindow = null,Object? sleepTimerWindowDuration = null,Object? playOnStartup = null,Object? imageResolutionGridView = null,Object? imageResolutionListView = null,Object? imageMaxSize = null,Object? stackedImagesCardMaxWidth = null,Object? listViewImageSize = null,Object? showNavbarAlways = null,Object? offlineMode = null,Object? defaultDownloadsLocationAudiobooks = freezed,Object? defaultDownloadsLocationPodcasts = freezed,Object? useWavySlider = null,Object? isEqualizerEnabled = null,Object? equalizerPresetId = null,Object? loudnessGainDb = null,}) {
  return _then(_UserSettings(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,currentLibrary: freezed == currentLibrary ? _self.currentLibrary : currentLibrary // ignore: cast_nullable_to_non_nullable
as Library?,navTargets: null == navTargets ? _self._navTargets : navTargets // ignore: cast_nullable_to_non_nullable
as List<NavTarget>,hiddenNavTargets: null == hiddenNavTargets ? _self._hiddenNavTargets : hiddenNavTargets // ignore: cast_nullable_to_non_nullable
as List<NavTarget>,libraryDisplayMode: null == libraryDisplayMode ? _self.libraryDisplayMode : libraryDisplayMode // ignore: cast_nullable_to_non_nullable
as DisplayMode,collapseSeries: null == collapseSeries ? _self.collapseSeries : collapseSeries // ignore: cast_nullable_to_non_nullable
as bool,seriesDisplayMode: null == seriesDisplayMode ? _self.seriesDisplayMode : seriesDisplayMode // ignore: cast_nullable_to_non_nullable
as DisplayMode,authorDisplayMode: null == authorDisplayMode ? _self.authorDisplayMode : authorDisplayMode // ignore: cast_nullable_to_non_nullable
as DisplayMode,startupNav: null == startupNav ? _self.startupNav : startupNav // ignore: cast_nullable_to_non_nullable
as NavTarget,navLabelBehavior: null == navLabelBehavior ? _self.navLabelBehavior : navLabelBehavior // ignore: cast_nullable_to_non_nullable
as NavigationDestinationLabelBehavior,dateTimeFormat: null == dateTimeFormat ? _self.dateTimeFormat : dateTimeFormat // ignore: cast_nullable_to_non_nullable
as String,fontFamily: null == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as String,fontScale: null == fontScale ? _self.fontScale : fontScale // ignore: cast_nullable_to_non_nullable
as double,skipForward: null == skipForward ? _self.skipForward : skipForward // ignore: cast_nullable_to_non_nullable
as Duration,skipBackward: null == skipBackward ? _self.skipBackward : skipBackward // ignore: cast_nullable_to_non_nullable
as Duration,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,stackedImagesVisible: null == stackedImagesVisible ? _self.stackedImagesVisible : stackedImagesVisible // ignore: cast_nullable_to_non_nullable
as int,historyLimit: null == historyLimit ? _self.historyLimit : historyLimit // ignore: cast_nullable_to_non_nullable
as int,downloadOnUnmeteredOnly: null == downloadOnUnmeteredOnly ? _self.downloadOnUnmeteredOnly : downloadOnUnmeteredOnly // ignore: cast_nullable_to_non_nullable
as bool,showChapterPositionInHistory: null == showChapterPositionInHistory ? _self.showChapterPositionInHistory : showChapterPositionInHistory // ignore: cast_nullable_to_non_nullable
as bool,useBinaryBytes: null == useBinaryBytes ? _self.useBinaryBytes : useBinaryBytes // ignore: cast_nullable_to_non_nullable
as bool,minBufferDuration: null == minBufferDuration ? _self.minBufferDuration : minBufferDuration // ignore: cast_nullable_to_non_nullable
as Duration,marqueeSpeed: null == marqueeSpeed ? _self.marqueeSpeed : marqueeSpeed // ignore: cast_nullable_to_non_nullable
as double,rememberSort: null == rememberSort ? _self.rememberSort : rememberSort // ignore: cast_nullable_to_non_nullable
as bool,librarySortAscending: null == librarySortAscending ? _self.librarySortAscending : librarySortAscending // ignore: cast_nullable_to_non_nullable
as bool,authorSortAscending: null == authorSortAscending ? _self.authorSortAscending : authorSortAscending // ignore: cast_nullable_to_non_nullable
as bool,seriesSortAscending: null == seriesSortAscending ? _self.seriesSortAscending : seriesSortAscending // ignore: cast_nullable_to_non_nullable
as bool,downloadSortAscending: null == downloadSortAscending ? _self.downloadSortAscending : downloadSortAscending // ignore: cast_nullable_to_non_nullable
as bool,audiobookSortValue: null == audiobookSortValue ? _self.audiobookSortValue : audiobookSortValue // ignore: cast_nullable_to_non_nullable
as AudiobookSort,podcastSortValue: null == podcastSortValue ? _self.podcastSortValue : podcastSortValue // ignore: cast_nullable_to_non_nullable
as PodcastSort,authorSortValue: null == authorSortValue ? _self.authorSortValue : authorSortValue // ignore: cast_nullable_to_non_nullable
as AuthorSort,seriesSortValue: null == seriesSortValue ? _self.seriesSortValue : seriesSortValue // ignore: cast_nullable_to_non_nullable
as SeriesSort,downloadSortValue: null == downloadSortValue ? _self.downloadSortValue : downloadSortValue // ignore: cast_nullable_to_non_nullable
as DownloadSort,fadeOnSleep: null == fadeOnSleep ? _self.fadeOnSleep : fadeOnSleep // ignore: cast_nullable_to_non_nullable
as bool,fadeOnSleepDuration: null == fadeOnSleepDuration ? _self.fadeOnSleepDuration : fadeOnSleepDuration // ignore: cast_nullable_to_non_nullable
as Duration,fadeOnSleepMinVolume: null == fadeOnSleepMinVolume ? _self.fadeOnSleepMinVolume : fadeOnSleepMinVolume // ignore: cast_nullable_to_non_nullable
as double,pinnedPlayerActions: null == pinnedPlayerActions ? _self._pinnedPlayerActions : pinnedPlayerActions // ignore: cast_nullable_to_non_nullable
as List<FullPlayerActions>,scrollThumbVisibility: null == scrollThumbVisibility ? _self.scrollThumbVisibility : scrollThumbVisibility // ignore: cast_nullable_to_non_nullable
as bool,scrollThumbDuration: null == scrollThumbDuration ? _self.scrollThumbDuration : scrollThumbDuration // ignore: cast_nullable_to_non_nullable
as Duration,scrollThumbHeight: null == scrollThumbHeight ? _self.scrollThumbHeight : scrollThumbHeight // ignore: cast_nullable_to_non_nullable
as double,scrollThumbWidth: null == scrollThumbWidth ? _self.scrollThumbWidth : scrollThumbWidth // ignore: cast_nullable_to_non_nullable
as double,showMiniPlayerSeekButtons: null == showMiniPlayerSeekButtons ? _self.showMiniPlayerSeekButtons : showMiniPlayerSeekButtons // ignore: cast_nullable_to_non_nullable
as bool,playerBackgroundTheme: null == playerBackgroundTheme ? _self.playerBackgroundTheme : playerBackgroundTheme // ignore: cast_nullable_to_non_nullable
as PlayerBackgroundTheme,playbackControlsLayout: null == playbackControlsLayout ? _self.playbackControlsLayout : playbackControlsLayout // ignore: cast_nullable_to_non_nullable
as PlaybackControlsLayout,showChapterProgressSlider: null == showChapterProgressSlider ? _self.showChapterProgressSlider : showChapterProgressSlider // ignore: cast_nullable_to_non_nullable
as bool,showCoverInFullPlayer: null == showCoverInFullPlayer ? _self.showCoverInFullPlayer : showCoverInFullPlayer // ignore: cast_nullable_to_non_nullable
as bool,scaleTimeBySpeed: null == scaleTimeBySpeed ? _self.scaleTimeBySpeed : scaleTimeBySpeed // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSeek: null == osNotificationCanSeek ? _self.osNotificationCanSeek : osNotificationCanSeek // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSkip: null == osNotificationCanSkip ? _self.osNotificationCanSkip : osNotificationCanSkip // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSkipChapter: null == osNotificationCanSkipChapter ? _self.osNotificationCanSkipChapter : osNotificationCanSkipChapter // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanStop: null == osNotificationCanStop ? _self.osNotificationCanStop : osNotificationCanStop // ignore: cast_nullable_to_non_nullable
as bool,osNotificationCanSpeed: null == osNotificationCanSpeed ? _self.osNotificationCanSpeed : osNotificationCanSpeed // ignore: cast_nullable_to_non_nullable
as bool,hardwareClickToSkipChapters: null == hardwareClickToSkipChapters ? _self.hardwareClickToSkipChapters : hardwareClickToSkipChapters // ignore: cast_nullable_to_non_nullable
as bool,interruptionSkipBackward: null == interruptionSkipBackward ? _self.interruptionSkipBackward : interruptionSkipBackward // ignore: cast_nullable_to_non_nullable
as Duration,interruptionLongSkipThreshold: null == interruptionLongSkipThreshold ? _self.interruptionLongSkipThreshold : interruptionLongSkipThreshold // ignore: cast_nullable_to_non_nullable
as Duration,interruptionLongSkipBackward: null == interruptionLongSkipBackward ? _self.interruptionLongSkipBackward : interruptionLongSkipBackward // ignore: cast_nullable_to_non_nullable
as Duration,progressEndLabel: null == progressEndLabel ? _self.progressEndLabel : progressEndLabel // ignore: cast_nullable_to_non_nullable
as ProgressEndLabel,miniplayerSubtitleMode: null == miniplayerSubtitleMode ? _self.miniplayerSubtitleMode : miniplayerSubtitleMode // ignore: cast_nullable_to_non_nullable
as MiniplayerSubtitleMode,homeShelves: null == homeShelves ? _self._homeShelves : homeShelves // ignore: cast_nullable_to_non_nullable
as List<ShelfIdentity>,shakeDuringSleepTimer: null == shakeDuringSleepTimer ? _self.shakeDuringSleepTimer : shakeDuringSleepTimer // ignore: cast_nullable_to_non_nullable
as ShakeDuringSleepTimerAction,shakeSleepTimerAddMinutes: null == shakeSleepTimerAddMinutes ? _self.shakeSleepTimerAddMinutes : shakeSleepTimerAddMinutes // ignore: cast_nullable_to_non_nullable
as int,shakeSensitivity: null == shakeSensitivity ? _self.shakeSensitivity : shakeSensitivity // ignore: cast_nullable_to_non_nullable
as ShakeSensitivity,useNowPlayingTheme: null == useNowPlayingTheme ? _self.useNowPlayingTheme : useNowPlayingTheme // ignore: cast_nullable_to_non_nullable
as bool,parallelDownloads: null == parallelDownloads ? _self.parallelDownloads : parallelDownloads // ignore: cast_nullable_to_non_nullable
as int,autoDeleteListenedDownloads: null == autoDeleteListenedDownloads ? _self.autoDeleteListenedDownloads : autoDeleteListenedDownloads // ignore: cast_nullable_to_non_nullable
as bool,autoDeleteListenedDelay: null == autoDeleteListenedDelay ? _self.autoDeleteListenedDelay : autoDeleteListenedDelay // ignore: cast_nullable_to_non_nullable
as Duration,libraryPageSize: null == libraryPageSize ? _self.libraryPageSize : libraryPageSize // ignore: cast_nullable_to_non_nullable
as int,seriesPageSize: null == seriesPageSize ? _self.seriesPageSize : seriesPageSize // ignore: cast_nullable_to_non_nullable
as int,isSleepWindowOn: null == isSleepWindowOn ? _self.isSleepWindowOn : isSleepWindowOn // ignore: cast_nullable_to_non_nullable
as bool,sleepWindow: null == sleepWindow ? _self.sleepWindow : sleepWindow // ignore: cast_nullable_to_non_nullable
as (int, int,),sleepTimerWindowDuration: null == sleepTimerWindowDuration ? _self.sleepTimerWindowDuration : sleepTimerWindowDuration // ignore: cast_nullable_to_non_nullable
as Duration,playOnStartup: null == playOnStartup ? _self.playOnStartup : playOnStartup // ignore: cast_nullable_to_non_nullable
as bool,imageResolutionGridView: null == imageResolutionGridView ? _self.imageResolutionGridView : imageResolutionGridView // ignore: cast_nullable_to_non_nullable
as int,imageResolutionListView: null == imageResolutionListView ? _self.imageResolutionListView : imageResolutionListView // ignore: cast_nullable_to_non_nullable
as int,imageMaxSize: null == imageMaxSize ? _self.imageMaxSize : imageMaxSize // ignore: cast_nullable_to_non_nullable
as double,stackedImagesCardMaxWidth: null == stackedImagesCardMaxWidth ? _self.stackedImagesCardMaxWidth : stackedImagesCardMaxWidth // ignore: cast_nullable_to_non_nullable
as double,listViewImageSize: null == listViewImageSize ? _self.listViewImageSize : listViewImageSize // ignore: cast_nullable_to_non_nullable
as double,showNavbarAlways: null == showNavbarAlways ? _self.showNavbarAlways : showNavbarAlways // ignore: cast_nullable_to_non_nullable
as bool,offlineMode: null == offlineMode ? _self.offlineMode : offlineMode // ignore: cast_nullable_to_non_nullable
as bool,defaultDownloadsLocationAudiobooks: freezed == defaultDownloadsLocationAudiobooks ? _self.defaultDownloadsLocationAudiobooks : defaultDownloadsLocationAudiobooks // ignore: cast_nullable_to_non_nullable
as String?,defaultDownloadsLocationPodcasts: freezed == defaultDownloadsLocationPodcasts ? _self.defaultDownloadsLocationPodcasts : defaultDownloadsLocationPodcasts // ignore: cast_nullable_to_non_nullable
as String?,useWavySlider: null == useWavySlider ? _self.useWavySlider : useWavySlider // ignore: cast_nullable_to_non_nullable
as bool,isEqualizerEnabled: null == isEqualizerEnabled ? _self.isEqualizerEnabled : isEqualizerEnabled // ignore: cast_nullable_to_non_nullable
as bool,equalizerPresetId: null == equalizerPresetId ? _self.equalizerPresetId : equalizerPresetId // ignore: cast_nullable_to_non_nullable
as String,loudnessGainDb: null == loudnessGainDb ? _self.loudnessGainDb : loudnessGainDb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryCopyWith<$Res>? get currentLibrary {
    if (_self.currentLibrary == null) {
    return null;
  }

  return $LibraryCopyWith<$Res>(_self.currentLibrary!, (value) {
    return _then(_self.copyWith(currentLibrary: value));
  });
}
}

// dart format on
