# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/2.0.0/).

## [Unreleased]

## [v0.15.0] - 2026-12-28

### Added

- configurable episode count badge on podcast library cards/tiles
- remember episode sort & filter per podcast setting
- play oldest unplayed episode first for serial podcasts
- wheel color picker in app color
- scroll to book when opening a series from book detail screen
- configurable completed color and in-progress color in appearance settings
- settings search with flash-to-tile scroll reveal
- Android Auto home tab now lists all home shelves

### Changed

- moved offline mode toggle to server connection sheet
- combined app color and theme style into single sheet
- Now playing theme colors now match cover art more closely
- moved the more button into the player header
- updated full player UI
- Android Auto browse items now render as grid

## [v0.14.3] - 2026-12-20

### Fixed

- blank screen when going to home after logging in
- player controls now match the playing media's colors

## [v0.14.2] - 2026-12-19

### Added

- html renderer for book/episode description
- option to hide inactive nav targets from the More screen

### Changed

- bottom navbar re-tap scrolls to top or opens the tab's secondary action

### Fixed

- OIDC login issue

## [v0.14.1] - 2026-12-08

### Changed

- updated translations

## [v0.14.0] - 2026-11-27

### Added

- "Downloaded" filter in episode list
- widgets management screen to set a widget to "now playing" or change binding

### Changed

- screens that need a user account now shows login button instead of redirecting to login screen
- moved changelog tile to about screen
- full player actions edit view
- book progress moved to the top of full player

### Fixed

- downloaded books playable when logged out or the server is unreachable
- screens reloading on progress update

### Removed

- deprecated items cache box

## [v0.13.5] - 2026-11-18

### Fixed

- playback session model update for null values
- dismiss notification on download complete
- default download location respected

## [v0.13.4] - 2026-11-15

### Added

- 10-band equalizer with default/custom presets
- advanced app data manager
- loudness boost audio effect
- cover image in full player off setting

### Fixed

- slider position not set on seek
- download screen flickering during active downloads

## [v0.13.4-beta.1] - 2026-11-12

### Fixed

- app startup out-of-memory crash

## [v0.13.3] - 2026-11-11

### Added

- collapse button at the top of full player
- covers now scale down on press
- skeleton loading screens
- error badge & message for missing and invalid items

### Changed

- playback speed ui and presets
- load only the selected font on app start

### Fixed

- setting system font is now persisted
- offline mode not respected

## [v0.13.2] - 2026-11-09

### Added

- playback history screen
- unsynced sessions screen
- manual offline mode toggle
- set default download location for audiobooks and podcasts
- parallel downloads setting
- auto-delete listened downloads after a configurable delay
- tap cover image to play/pause in full player
- wavy progress bar setting with animated wave effect on the player slider

### Changed

- disabled predictive back transition
- tapping on download notification for active downloads
- remove unresponsive actions from notification
- player timestamps/slider use unscaled durations; only remaining time scales with speed

### Fixed

- close parent bottom sheets before opening sub-sheets
- android auto library not loading
- downloads not using local server URL
- Download resume in external folder creating duplicate files

## [v0.13.1] - 2026-11-03

### Added

- downloads on unmetered networks only setting with waiting state
- podcast chapters support
- storage space stats in downloads settings
- sleep events in playback history

### Changed

- auto-remove logs older than a day

### Fixed

- downloaded items from other servers will show cached
- socket connection check for offline mode

## [v0.13.0] - 2026-10-23

### Added

- play/pause badge on media widget to toggle playback without opening the app
- online users list for admins
- setting to show navbar in most screens
- show what's new on app update
- changelog screen

### Changed

- connection status sheet with socket/network state, and manual reconnect

### Fixed

- HTTP requests are gated by network state instead of socket state
- player should minimize correctly in inner route
- obscure password toggle

## [v0.12.0] - 2026-10-10

### Added

- copy multiple logs at once
- edit metadata of books and podcasts

### Fixed

- go back to startup nav on final back press
- can remove/play media on restored queue
- widget binding and progress bar

## [v0.11.2-beta.1] - 2026-10-06

### Added

- more emojis to show on empty

### Fixed

- add debug logs for token operations
- android backup rules (no cloud backup)

## [v0.11.1] - 2026-10-02

### Added

- list view support for all screens based on display mode for each screen
- long-press series card or series list tile to open options
- image resolution (in grid/list view) configurable in library settings
- image/card sizes configurable in screen display & library settings

### Changed

- book, series, and author list tile ui update

### Fixed

- downloads screen remembers sort

## [v0.11.0] - 2026-09-30

### Added

- play on startup setting to automatically resume the last played item when the app opens
- minimal reset for each settings screen
- play link for each media item for autoplay via browser url
- home screen media widget with cover art
- local URL setting to configure a LAN address per server
- automatic local/remote URL usage based on network type and reachability

### Fixed

- android auto library items stuck in loading

## [v0.10.2] - 2026-09-23

### Added

- Norwegian translations

## [v0.10.2-beta.1] - 2026-09-23

### Added

- setting to use hardware next/previous buttons to skip chapters or rewind/fast forward

### Fixed

- downloaded items failing to play after path migration

## [v0.10.1] - 2026-09-19

### Added

- automatic sleep timer when playback starts within the configured window

### Fixed

- internal app storage downloads for subfolder tracks

## [v0.10.0] - 2026-09-18

### Added

- pagination to library and series screens

### Changed

- downloads migrated to server-like paths

### Fixed

- socket reconnection issue when switching user
- double loading animations
- enable android predictive back

## [v0.9.2] - 2026-09-17

### Changed

- sleep timer tracks playback state; ticks only while playing
- full player: show tracks list when chapter list empty

### Fixed

- sleep timer chapter ends now account for seeking and playback speed
- sleep shake sensitivity adjusted; strong vibration added for feedback
- progress bar tap, scrub and cancel work as expected

## [v0.9.1] - 2026-09-16

### Fixed

- multi-user media progress is filtered per user
- minor ui fixes
- duplicate downloads folder and permission check

## [v0.9.0] - 2026-09-10

### Added

- external storage download support

### Fixed

- long chapter names alignment in history sheet
- full player landscape mode
- can delete external storage and re-add downloads if valid

## [v0.8.1] - 2026-09-08

### Added

- shake during sleep timer & sensitivity settings
- now playing theme setting to use dominant color from current playing media for app-wide theme

### Changed

- replace player slider with new AppSlider supporting cancel-on-pull-up gesture

### Fixed

- socket to use refreshed access token
- fill gaps when chapters do not cover the whole book duration

## [v0.8.0] - 2026-09-04

### Added

- Android Auto browse and playback
- Android Auto offline downloads
- Android Auto search
- OS notification stop button
- OS notification playback speed cycle
- reorder and show/hide home screen shelves

## [v0.7.3] - 2026-09-01

### Changed

- miniplayer title now shows chapter name when chapter progress slider is enabled, book title otherwise
- settings sections are now collapsible

### Added

- a new progress bar in book detail screen to show local session progress
- tap the progress slider's end duration label (full player) to toggle between total and remaining time
- miniplayer subtitle is now configurable: show remaining time, current position, or both

### Fixed

- fix offline progress reverting to older position after sync

## [v0.7.2] - 2026-08-30

### Fixed

- sleep timer now restores original volume when adding/setting time during fade-out
- android 17 local network access permission

## [v0.7.1] - 2026-08-29

### Fixed

- downloaded books over-reported time listened while offline, inflating stats

## [v0.7.0] - 2026-08-27

### Added

- collections & playlists screens
- setting to control covers shown in stacked item cards
- playback queue: enqueue books or episodes, reorder, and remove

### Changed

- reorganized settings: scroll thumb moved to customization and player UI controls to player settings

### Fixed

- excessive api requests on socket reconnect

## [v0.6.3] - 2026-08-23

### Added

- Polish translations

### Fixed

- unsupported device language fallback properly to english
- podcast episode sessions resume from last progress

## [v0.6.2] - 2026-08-23

### Fixed

- crashes and unresponsive buttons on non-English languages

## [v0.6.1] - 2026-08-21

### Added

- support android 17
- OS notification controls: seek, skip forward/rewind, and skip chapter toggles
- configurable skip-back after an external sound (e.g. notification) interrupts playback
- persist media progress locally and order the downloads by most recently listened when offline
- downloads: search by title or author, sort by title, author, size, added, or last played with ascending/descending, and show completed downloads as a grid

### Fixed

- miniplayer now respects the chapter progress bar setting for remaining time
- player time displays now respect the scale time by speed setting
- session sync interval capped at 5 minutes
- audio no longer stays silent after an external notification interrupts playback

## [v0.6.0] - 2026-08-13

### Added

- admin panel: library scan
- library item "more" actions: re-scan, remove progress, mark complete, and remove from continue listening
- more actions can also be triggered by long press of item card on home screen
- playback history tile now shows chapter name alongside position
- time adjusted per speed setting, chapter/total progress bar toggle

### Fixed

- local playback session losing listen time

## [v0.5.14] - 2026-08-01

### Added

- swedish translations

### Fixed

- speed change not saving when button is in overflow

## [v0.5.13] - 2026-07-27

### Added

- new playback control layouts - default, compact and big

### Fixed

- get updated progress on refresh in home screen & item detail screen

## [v0.5.12] - 2026-07-25

### Added

- show minutes synced in playback history

### Fixed

- miniplayer blur theme bleed
- rewinding to previous chapter
- os notification icons for player are now the same as in-app icons

## [v0.5.11] - 2026-07-23

### Added

- setting to show/hide seek buttons in miniplayer
- player background theme options

### Fixed

- various minor ui changes

## [v0.5.10] - 2026-07-21

### Added

- end of chapter(s) in sleep timer

### Fixed

- media progress update

## [v0.5.9] - 2026-07-18

### Added

- Bookmarks: add, modify, seek to position

### Fixed

- Advanced settings tile to the settings screen
- Use playback session's public track URLs

## [v0.5.8] - 2026-07-17

### Added

- Play button on continue listening books

### Changed

- Reorganized settings into grouped categories
- Moved navigation settings into Appearance
- Moved backup, HTTP logs, cert trust, app cache into Advanced settings

## [v0.5.7] - 2026-07-15

### Added

- bug report copied to clipboard

### Fixed

- Skip-back now restarts the chapter after 3 seconds instead of jumping to the start
- Close session on fatal playback error

## [v0.5.6] - 2026-07-15

### Added

- Customizable full player action buttons via "more"
- Scroll thumb customization
- Backup and restore of all accounts, settings and playback history

### Fixed

- Player stop with mini player dismiss race condition

## [v0.5.5] - 2026-07-09

### Changed

- refactored server connection into a single provider
- Minor UI fixes

## [v0.5.4] - 2026-07-08

### Added

- trust all certificates setting
- custom headers

## [v0.5.3] - 2026-07-07

### Added

- Scrollbar for episode list
- Sleep timer audio fade-out and customization options

### Fixed

- Episode list scroll lag
- Sleep timer persists off-screen

## [v0.5.2] - 2026-07-05

### Fixed

- Improve scrollbar and drag handling
- Podcast enclosure model updated

## [v0.5.1] - 2026-07-05

### Added

- "Latest" navigation button for recent episodes

### Changed

- Episode tile UI improvements

### Fixed

- Socket reconnection on connection status change

## [v0.5.0] - 2026-07-04

### Changed

- Refactored download storage to use safe ID-based paths with automatic migration from old paths

### Fixed

- Enable podcast episode downloads
- Local session offline progress restoration
- Show downloads in home screen when offline
- Item detail provider cache fallback

## [v0.4.8] - 2026-07-01

### Fixed

- Disable downloads for episodes
- Changed "not started" filter to "incomplete" for episodes
- Podcast episode published date now nullable
- Session sync and cleanup skipped when offline

## [v0.4.7] - 2026-06-30

### Added

- Support for downloading podcast episodes for offline playback
- Display queue position for pending downloads in the downloads list

### Fixed

- Download queue race condition
- Dismiss download notification on cancel
- Ensure downloads run and display in order based on queue time
- Scroll Position in bottom nav tabs is now saved
- Navigation tab reordering bug when dragging tiles down

## [v0.4.6] - 2026-06-27

### Added

- Custom app color with hex input and live preview
- Device colors selection
- Theme style selection (balanced, close match, vibrant, etc.)

## [v0.4.5] - 2026-06-26

### Added

- Podcast episode progress with mark complete and remove actions
- Episode play button with smart resume for podcasts

### Changed

- Logout and switch account moved to Settings with confirmation dialogs
- Show episode number badge on library cards
- Hide chapter position toggle for podcasts in history sheet
- Updated types of podcast metadata fields

### Fixed

- onClose callback on playback complete
- Instant dialog dismiss for episode play confirmation
- Series progress calculation for collapsed series in library

## [v0.4.5-beta.1] - 2026-06-26

### Fixed

- Crash parsing podcast metadata

## [v0.4.4] - 2026-06-25

### Fixed

- Sync playback position and index to OS media controls during playback

## [v0.4.3] - 2026-06-24

### Fixed

- Content padding to prevent overlap with Android navigation buttons
- Bottom padding in about screen
- Image sizing on smaller screens

## [v0.4.2] - 2026-06-22

### Added

- Library settings screen with "remember sort" toggle to persist sort

## [v0.4.1] - 2026-06-21

### Added

- Podcast episode metadata sheet with full details
- Episode progress percentage displayed inline in episode list tiles
- Play confirmation dialog when tapping an episode tile

### Changed

- Episode list tile simplified
- Hide action buttons for podcasts

## [v0.4.0] - 2026-06-20

### Added

- Can browse podcast libraries
- Podcast episode list with filter and sort within item detail screen

## [v0.3.0] - 2026-06-19

### Added

- Per-book speed is now persisted across sessions
- Marquee speed setting to control how fast scrolling title text animates

### Fixed

- Seeking to position from history sheet
- Force logout when wrong user is active
- Marquee scroll controller crash guard

## [v0.3.0-beta.2] - 2026-06-17

### Added

- Binary units for size display (B, KB, MB, GB)
- Audio tracks info sheet in item details
- User permissions handling (download button hidden when not permitted)
- Per-book speed setting (separate from global speed)
- Audio buffer configuration in player settings
- Server details in connection status

### Fixed

- Stream subscription cancellation
- Timer sync interval accuracy
- Marquee text display (scrolling title text)

## [v0.3.0-beta.1] - 2026-06-15

### Changed

- Refactored internal playback, storage, and provider layers with no user-facing changes

### Fixed

- Server not being deleted properly
- Search screen back arrow removed
- App initialization order (localizations before runApp)

## [v0.2.10] - 2026-06-06

### Added

- Chapter position display in playback history events

### Fixed

- Listen time accumulation (was rolling back instead of accumulating)

## [v0.2.9] - 2026-06-06

### Added

- Download notifications with foreground service

### Fixed

- Seek position accuracy
- Audio playback state updates
- Connection detail sheet title

## [v0.2.8] - 2026-05-18

### Added

- Volume slider control in the full player
- Separate sync interval setting for metered connections

### Fixed

- Playback state update synchronization
- Seeking within chapter boundaries
- Session cleanup when server returns 404

## [v0.2.7] - 2026-05-18

### Added

- Stats screen with listening statistics, streaks, and recent sessions
- Full metadata sheet for detailed media information
- Connection status icon in the UI
- Consistent app bar across screens
- Acknowledgments section in About screen
- HTTP logging toggle in settings

### Fixed

- Battery drain from excessive background operations

## [v0.2.6] - 2026-05-08

### Added

- Download queue with status tracking (downloading, completed, failed)
- Completed download tiles in downloads tab
- "Download only on unmetered networks" setting
- Download status badges on library items and tabs
- Offline playback for downloaded content

### Fixed

- Playback position resets when switching users/servers
- Downloaded items from different servers handled correctly
- Download pause delay
- Downloads tab syncing across sessions
- Stale library items after download cleanup

## [v0.2.5] - 2026-04-27

### Fixed

- App icon padding in launcher

## [v0.2.4] - 2026-04-26

### Added

- iOS platform support

### Changed

- New icon set

### Fixed

- Audio transcoding: audio sources now correctly selected based on MIME type

## [v0.2.3] - 2026-04-22

### Fixed

- Null values in media progress tracking

## [v0.2.2] - 2026-04-22

### Added

- Bug reporting with easy access from server list and logs screen
- Logs button for quick access to debug logs

### Fixed

- Duration error message display
- Old session cleanup

## [v0.2.1] - 2026-04-18

### Added

- New bottom sheet for chapter list
- Custom app dialog component

### Fixed

- Seek to correct time

## [v0.2.0] - 2026-04-17

### Added

- Downloads: download audiobooks for offline playback
- Download queue with status tracking
- Download button with progress indicators on library items
- Size information in media metadata
- Connection info display

### Fixed

- Local session not closing properly
- Error handling improvements across the app

## [v0.1.5] - 2026-04-10

### Added

- OAuth / OIDC authentication: sign in with OpenID Connect providers
- Custom login form for OAuth flow

### Fixed

- User login issue during OAuth flow

## [v0.1.5-beta.1] - 2026-04-08

### Added

- OAuth / OIDC authentication support

### Fixed

- User login issue during OAuth flow

## [v0.1.4] - 2026-04-03

### Added

- Seek to start button
- Play button loading state indicator

### Fixed

- Playback history not being saved
- Playback event synchronization
- Player stops when logging out

## [v0.1.3] - 2026-03-30

### Added

- Playback history: track what you have listened to, with a history button in the player

## [v0.1.2] - 2026-03-28

### Added

- Search: find content across your library
- Collapsible series filter
- Filter active indicator dot on library screens

## [v0.1.1] - 2026-03-24

### Added

- Sync interval setting (wheel picker)
- Startup navigation preference to choose which tab opens on launch
- Display mode setting (grid/list)
- Reorderable navigation tabs
- Clear app cache button

## [v0.1] - 2026-03-16

### Added

- Initial release: core Audiobookshelf streaming client
- Library browsing with tabs and filtering
- Full player with playback controls and mini player
- Series browsing and filtering
- Chapter support with skip functionality
- Skip interval settings
- Speed control
- Sleep timer
- User authentication
- Settings screen with user and player preferences
- Session management with server sync
- Media progress tracking across screens
- WebSocket sync for real-time updates
- Hive local storage for cache
- Shell route navigation
- Filter and sort buttons for library screens
- Custom fonts support
- Dynamic theme support

[Unreleased]: https://github.com/likhithpraveenk/storii/compare/v0.15.0...HEAD
[v0.15.0]: https://github.com/likhithpraveenk/storii/compare/v0.14.3...v0.15.0
[v0.14.3]: https://github.com/likhithpraveenk/storii/compare/v0.14.2...v0.14.3
[v0.14.2]: https://github.com/likhithpraveenk/storii/compare/v0.14.1...v0.14.2
[v0.14.1]: https://github.com/likhithpraveenk/storii/compare/v0.14.0...v0.14.1
[v0.14.0]: https://github.com/likhithpraveenk/storii/compare/v0.13.5...v0.14.0
[v0.13.5]: https://github.com/likhithpraveenk/storii/compare/v0.13.4...v0.13.5
[v0.13.4]: https://github.com/likhithpraveenk/storii/compare/v0.13.3...v0.13.4
[v0.13.4-beta.1]: https://github.com/likhithpraveenk/storii/compare/v0.13.3...v0.13.4-beta.1
[v0.13.3]: https://github.com/likhithpraveenk/storii/compare/v0.13.2...v0.13.3
[v0.13.2]: https://github.com/likhithpraveenk/storii/compare/v0.13.1...v0.13.2
[v0.13.1]: https://github.com/likhithpraveenk/storii/compare/v0.13.0...v0.13.1
[v0.13.0]: https://github.com/likhithpraveenk/storii/compare/v0.12.0...v0.13.0
[v0.12.0]: https://github.com/likhithpraveenk/storii/compare/v0.11.2-beta.1...v0.12.0
[v0.11.2-beta.1]: https://github.com/likhithpraveenk/storii/compare/v0.11.1...v0.11.2-beta.1
[v0.11.1]: https://github.com/likhithpraveenk/storii/compare/v0.11.0...v0.11.1
[v0.11.0]: https://github.com/likhithpraveenk/storii/compare/v0.10.2...v0.11.0
[v0.10.2]: https://github.com/likhithpraveenk/storii/compare/v0.10.2-beta.1...v0.10.2
[v0.10.2-beta.1]: https://github.com/likhithpraveenk/storii/compare/v0.10.1...v0.10.2-beta.1
[v0.10.1]: https://github.com/likhithpraveenk/storii/compare/v0.10.0...v0.10.1
[v0.10.0]: https://github.com/likhithpraveenk/storii/compare/v0.9.2...v0.10.0
[v0.9.2]: https://github.com/likhithpraveenk/storii/compare/v0.9.1...v0.9.2
[v0.9.1]: https://github.com/likhithpraveenk/storii/compare/v0.9.0...v0.9.1
[v0.9.0]: https://github.com/likhithpraveenk/storii/compare/v0.8.1...v0.9.0
[v0.8.1]: https://github.com/likhithpraveenk/storii/compare/v0.8.0...v0.8.1
[v0.8.0]: https://github.com/likhithpraveenk/storii/compare/v0.7.3...v0.8.0
[v0.7.3]: https://github.com/likhithpraveenk/storii/compare/v0.7.2...v0.7.3
[v0.7.2]: https://github.com/likhithpraveenk/storii/compare/v0.7.1...v0.7.2
[v0.7.1]: https://github.com/likhithpraveenk/storii/compare/v0.7.0...v0.7.1
[v0.7.0]: https://github.com/likhithpraveenk/storii/compare/v0.6.3...v0.7.0
[v0.6.3]: https://github.com/likhithpraveenk/storii/compare/v0.6.2...v0.6.3
[v0.6.2]: https://github.com/likhithpraveenk/storii/compare/v0.6.1...v0.6.2
[v0.6.1]: https://github.com/likhithpraveenk/storii/compare/v0.6.0...v0.6.1
[v0.6.0]: https://github.com/likhithpraveenk/storii/compare/v0.5.14...v0.6.0
[v0.5.14]: https://github.com/likhithpraveenk/storii/compare/v0.5.13...v0.5.14
[v0.5.13]: https://github.com/likhithpraveenk/storii/compare/v0.5.12...v0.5.13
[v0.5.12]: https://github.com/likhithpraveenk/storii/compare/v0.5.11...v0.5.12
[v0.5.11]: https://github.com/likhithpraveenk/storii/compare/v0.5.10...v0.5.11
[v0.5.10]: https://github.com/likhithpraveenk/storii/compare/v0.5.9...v0.5.10
[v0.5.9]: https://github.com/likhithpraveenk/storii/compare/v0.5.8...v0.5.9
[v0.5.8]: https://github.com/likhithpraveenk/storii/compare/v0.5.7...v0.5.8
[v0.5.7]: https://github.com/likhithpraveenk/storii/compare/v0.5.6...v0.5.7
[v0.5.6]: https://github.com/likhithpraveenk/storii/compare/v0.5.5...v0.5.6
[v0.5.5]: https://github.com/likhithpraveenk/storii/compare/v0.5.4...v0.5.5
[v0.5.4]: https://github.com/likhithpraveenk/storii/compare/v0.5.3...v0.5.4
[v0.5.3]: https://github.com/likhithpraveenk/storii/compare/v0.5.2...v0.5.3
[v0.5.2]: https://github.com/likhithpraveenk/storii/compare/v0.5.1...v0.5.2
[v0.5.1]: https://github.com/likhithpraveenk/storii/compare/v0.5.0...v0.5.1
[v0.5.0]: https://github.com/likhithpraveenk/storii/compare/v0.4.8...v0.5.0
[v0.4.8]: https://github.com/likhithpraveenk/storii/compare/v0.4.7...v0.4.8
[v0.4.7]: https://github.com/likhithpraveenk/storii/compare/v0.4.6...v0.4.7
[v0.4.6]: https://github.com/likhithpraveenk/storii/compare/v0.4.5...v0.4.6
[v0.4.5]: https://github.com/likhithpraveenk/storii/compare/v0.4.5-beta.1...v0.4.5
[v0.4.5-beta.1]: https://github.com/likhithpraveenk/storii/compare/v0.4.4...v0.4.5-beta.1
[v0.4.4]: https://github.com/likhithpraveenk/storii/compare/v0.4.3...v0.4.4
[v0.4.3]: https://github.com/likhithpraveenk/storii/compare/v0.4.2...v0.4.3
[v0.4.2]: https://github.com/likhithpraveenk/storii/compare/v0.4.1...v0.4.2
[v0.4.1]: https://github.com/likhithpraveenk/storii/compare/v0.4.0...v0.4.1
[v0.4.0]: https://github.com/likhithpraveenk/storii/compare/v0.3.0...v0.4.0
[v0.3.0]: https://github.com/likhithpraveenk/storii/compare/v0.3.0-beta.2...v0.3.0
[v0.3.0-beta.2]: https://github.com/likhithpraveenk/storii/compare/v0.3.0-beta.1...v0.3.0-beta.2
[v0.3.0-beta.1]: https://github.com/likhithpraveenk/storii/compare/v0.2.10...v0.3.0-beta.1
[v0.2.10]: https://github.com/likhithpraveenk/storii/compare/v0.2.9...v0.2.10
[v0.2.9]: https://github.com/likhithpraveenk/storii/compare/v0.2.8...v0.2.9
[v0.2.8]: https://github.com/likhithpraveenk/storii/compare/v0.2.7...v0.2.8
[v0.2.7]: https://github.com/likhithpraveenk/storii/compare/v0.2.6...v0.2.7
[v0.2.6]: https://github.com/likhithpraveenk/storii/compare/v0.2.5...v0.2.6
[v0.2.5]: https://github.com/likhithpraveenk/storii/compare/v0.2.4...v0.2.5
[v0.2.4]: https://github.com/likhithpraveenk/storii/compare/v0.2.3...v0.2.4
[v0.2.3]: https://github.com/likhithpraveenk/storii/compare/v0.2.2...v0.2.3
[v0.2.2]: https://github.com/likhithpraveenk/storii/compare/v0.2.1...v0.2.2
[v0.2.1]: https://github.com/likhithpraveenk/storii/compare/v0.2.0...v0.2.1
[v0.2.0]: https://github.com/likhithpraveenk/storii/compare/v0.1.5...v0.2.0
[v0.1.5]: https://github.com/likhithpraveenk/storii/compare/v0.1.5-beta.1...v0.1.5
[v0.1.5-beta.1]: https://github.com/likhithpraveenk/storii/compare/v0.1.4...v0.1.5-beta.1
[v0.1.4]: https://github.com/likhithpraveenk/storii/compare/v0.1.3...v0.1.4
[v0.1.3]: https://github.com/likhithpraveenk/storii/compare/v0.1.2...v0.1.3
[v0.1.2]: https://github.com/likhithpraveenk/storii/compare/v0.1.1...v0.1.2
[v0.1.1]: https://github.com/likhithpraveenk/storii/compare/v0.1...v0.1.1
[v0.1]: https://github.com/likhithpraveenk/storii/compare/3fd448b...v0.1
