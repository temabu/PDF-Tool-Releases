# Changelog

## Unreleased

## 1.6.1.0 - 2026-12-18

### Improved

- Reduced new-install payload size by approximately 33.15 MiB by omitting QPDF manuals, examples, headers and development libraries from release packages.
- Retained all bundled QPDF binaries, with standalone Apache licence and QPDF copyright notices.
- Added an online QPDF documentation link to About > Third-party components.
- Left documentation from older installations untouched during in-place upgrades.

### Validation

- Verified the release staging output, unchanged runtime binaries and retained licence notices.
- Confirmed staged QPDF processes PDFs successfully and the application builds without warnings or errors.

## 1.6.0.0 - 2026-12-18

### Fixed

- Replaced duplicate-launch .NET errors with a simple "PDF Tool is already running" popup.
- Restored and brought forward the existing window, including when minimized, or reopened it if closed.
- Prevented duplicate launches from starting another server or clearing staged dropped files.

### Improved

- Made the tray's Open PDF Tool command restore the existing window instead of opening another.
- Made duplicate launches with `--no-browser` print a short message and exit cleanly without a popup.

### Validation

- Passed integration tests covering clean duplicate exits, staged-file preservation and existing PDF operations.
- Verified native popup handling, real-browser window tracking, minimized-window restoration, reopening closed windows and recovery after an unexpected application exit.

## 1.5.1.0 - 2026-12-18

### Added

- Added About > View changelog, opening a scrollable, themed popup with changes across versions.
- Bundled release history for offline viewing in installed copies.

### Improved

- Added Close/Escape handling, focus restoration and scroll reset when the changelog is reopened.
- Updated release packaging to include the dated notes for the version being built.

### Validation

- Verified changelog themes, error handling, small-window layout and published output.

## 1.5.0.0 - 2026-12-18

### Added

- Added persistent Windows Light and Windows Dark schemes using the supplied reference palettes, including control states, dialogs and status messages.
- Made Dark reflect the selected Windows scheme and remain disabled, while preserving the existing ING/Alternative preference.
- Added a full-width divider beneath the tabs: dark in light modes and light in dark modes.

### Validation

- Verified palette values, persistence, live page-selection updates, keyboard controls and existing theme compatibility.
- Documented the supplied Windows Dark pressed-button contrast limitation.

## 1.4.0.0 - 2026-12-18

### Added

- Added Multi-file custom-text watermarks and QR codes with separate watermarking and QR batch counters.
- Added persistent ING and Alternative colour schemes with an independent Dark option.
- Added Reset Tabs controls to close all open PDF viewer tabs.
- Added a once-per-build or installation reminder to refresh with Ctrl+F5.

### Improved

- Matched Multi-file watermark controls to Watermarks and QR, with tighter option spacing.
- Made file and folder selection start in the configured Source Files folder while allowing navigation to parent folders and other drives.
- Added coordinated tab, button, popup and file-selection colours, with grey input fields in dark mode.
- Made Multi-file processing skip and report files that lack the selected QR page.

### Fixed

- Required the necessary insertion file, watermark choice, custom text or QR settings before enabling Multi-file GO.
- Reset relevant options and fields when their source selections are cleared.
- Cleared the watermark-type selection when Multi-file insertion is selected.
- Made merge ordering start sequentially and swap existing positions when changed.

### Validation

- Added integration regression coverage and verified processing, interface behaviour, colour values and saved preferences.

## 1.3.0.0 - 2026-12-17

- Added URL QR codes with page, position and size selection and an 8-point caption.
- Renamed the Watermarks tab to Watermarks and QR and compacted its watermark lists.
- Updated About, third-party notices and documentation for the QR feature.

## 1.2.2.0 - 2026-12-17

- Configured NSIS to sign and timestamp the uninstaller during packaging.
- Updated the signing script and release documentation.
- Verified that signing failures stop the NSIS build.

## 1.2.1.0 - 2026-12-17

- Fixed custom watermarks to rise from bottom-left to top-right.
- Fixed QPDF compression warnings from generated watermark templates.
- Changed custom watermark text to blue-grey at 24% opacity.
- Updated the custom watermark UI description and documentation.

## 1.2.0.0 - 2026-12-17

- Added custom-text watermarks with automatically sized text and embedded DejaVu Sans Bold.
- Updated built-in watermark choices and template mappings for A4, landscape and PowerPoint documents.
- Added watermark template information to processing logs and third-party notices to About.
- Added a getting-started dialog and separated external QPDF settings from default folders.
- Added in-place installer upgrades with settings preservation, watermark backups and downgrade protection.
- Added a release script to publish, sign and package the application and sign the installer.
- Added optional Major, Minor and Patch release increments with aligned application, installer and changelog versions.

## 1.0.0.0

- Initial formal release with a local web interface, QPDF-backed page operations and visual page selection.
