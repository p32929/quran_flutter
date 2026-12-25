# Changelog

All notable changes to Al Quran, newest first, by release.

## [Unreleased]

### Added
- A Privacy Policy link in the About sheet, next to the other links.
- The full privacy policy, in `PRIVACY_POLICY.md`: it names the app and the developer as on Google Play, every server the app contacts, and how to delete your data.

### Changed
- The Android app no longer lists the notification permission, which it never asked for. The playback controls do not need it.

### Fixed
- The About sheet scrolls, so all its links can be reached on short screens and in landscape.

## [2.0.1] - 2026-11-12

### Added
- Sound now plays on Windows and Linux (Linux needs libmpv).
- Memorize works in the web version: it streams the recitation and loops it, with no download step.

### Changed
- End-to-end tests run the real app on Android, iPhone, macOS, Windows, Linux and the web.

## [2.0.0] - 2026-11-12

### Added
- Memorize: pick a reciter, download a surah for offline use, and loop a chosen range of ayahs.
- Downloaded reciters are remembered per surah and listed at the top.
- Playback keeps going when the screen sleeps, with lock-screen, notification and headset controls.
- 42 reciters to choose from (was 17).
- Release builds for every platform: Android, iPhone and iPad, macOS, Windows (installer and zip), Linux and web.

### Changed
- The app is now called "Al Quran", with a new icon on every platform.
- Much smaller Android download (16 MB instead of 59 MB): one APK per phone chip.
- One consistent top bar on every screen.
- Playback starts faster.

### Fixed
- The Source Code and Portfolio links in About did not open on Android 11 and newer.
- Sharing works again on Android.

## [0.0.1] - 2026-07-25

### Added
- First public release, with downloads for Android, Windows, macOS, iPhone, Linux and web.
- Read the Quran with recitations (first version 2025-07-09).
- Play each ayah on its own; the ayah being recited glows and scrolls into view.
- Choose a translation: English, Bengali and Urdu built in, plus 251 more editions in 95 languages to download and use offline.
- Pick a default reciter.
- Web version.

### Fixed
- Text sizes changed when switching language.
- The play button stayed stuck after a recitation finished.
- Audio did not play on macOS.
