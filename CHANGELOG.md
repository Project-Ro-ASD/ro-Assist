# Changelog

All notable user-facing changes are documented here. Version numbers follow
[Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.3.0] - 2026-12-18

### Changed

- ro-Assist is now a first-login tour (*Welcome*). It introduces KDE Plasma,
  search and window switching, the Software Store, Hardware Center, Gallery,
  Music, Files, Screenshot and Printers with short animated scenes made from
  real screenshots.
- The interface is rewritten in Qt Quick and follows the system Ro theme,
  light or dark.
- The interface is available in the Ro-ASD installer languages: Turkish,
  English, Spanish, German, French, Brazilian Portuguese, Italian, Russian,
  Simplified Chinese, Japanese, Arabic and Persian (right-to-left).
- App pages open the app; Music, when missing, is shown in the Software Store.
- The tour runs natively on Wayland; the forced X11 platform is gone.

### Removed

- The maintenance center: system updates, game tools and printer support
  setup, the telemetry preference and the graphics risk checks. Updates are in
  the Software Store, printers in System Settings and hardware in Hardware
  Center.

## [0.2.6] - 2026-12-16

### Changed

- The app-store card now opens Ro-Store instead of Plasma Discover, which is no longer shipped on Ro-ASD.
- The command-line description names Ro-ASD instead of Fedora KDE.

## [0.2.5] - 2026-09-21

### Packaging

- Wrapped the RPM long description so Fedora rpmlint accepts the package metadata.
- Added rpmlint to the producer release gate so packaging errors are caught before Ro-Repo acceptance.

## [0.2.1] - 2026-09-07

### Improved

- Made the dashboard and maintenance pages usable at compact desktop sizes,
  including 1366×768, without clipped or overlapping controls.
- Reworked the information dialog so its colors, contrast, and actions match
  both light and dark themes.
- Replaced the dashboard placeholder with the bundled Ro-ASD vector logo.
- Moved system-risk checks off the UI thread to keep the application responsive.
- Hardened system command execution and package validation.

### Packaging

- Added separate Fedora RPM release assets for x86_64 and aarch64.
- Completed AppStream metadata for Discover, including project license,
  developer identity, clear descriptions, and content rating.
