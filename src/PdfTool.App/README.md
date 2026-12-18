# PDF Tool (web)

The application version is defined in `PdfTool.App.csproj`. See the [changelog](../../CHANGELOG.md) for release history.

Local web UI for the PDF Tool, backed by the bundled `qpdf` (`..\..\qpdf\bin\qpdf.exe`).
It listens on `127.0.0.1` only and reads/writes the existing `pdfsettings.json`.

## Run

```powershell
dotnet run --project src\PdfTool.App
```

Opens http://127.0.0.1:5080. Use `--no-browser` to skip opening a browser, or
`--urls http://127.0.0.1:PORT` to change the port. Requires the .NET 9 SDK/runtime.
The PDF Tool icon appears in the Windows system tray. Right-click it and select
**Open PDF Tool** to open the app window, or **Exit** to stop the web server.

On first use, a welcome dialog introduces the main features, drag-and-drop
selection, QPDF settings, and the tray icon. Dismissal is remembered in the
browser profile; reopen it any time using **Settings > Getting started**.

Launching PDF Tool again shows an "already running" message and restores its
existing window, including when minimized. If its browser window was closed,
it reopens without starting another server or clearing staged dropped files.
The tray's Open PDF Tool command also restores an existing window. Instance
detection is scoped to the current Windows user/session and configured listening
ports, so development servers on different ports remain independent.
With `--no-browser`, duplicate launches print a short message and exit without
showing a popup or opening a browser.

The first launch in each browser after a build or installation shows a Ctrl+F5
reminder. Builds carry a fresh identifier; reinstalling is detected from the
installer-generated uninstaller timestamp. UI assets are revalidated on reload.

**Settings > Colour scheme** switches immediately between **ING**, **Alternative**,
**Windows Light** and **Windows Dark**. The choice is saved automatically in the browser profile and
restored in future sessions, including in page-selection tabs. Open page-selection
tabs follow changes immediately. Alternative is the initial default and retains
the previous palette, except that ING and Alternative use `#89D6FD` for light tab content.
For ING and Alternative, the separate **Dark** checkbox changes tab content to `#340016` for ING or
`#111010` for Alternative, with white text. Its state is saved automatically and
also applies to open page-selection tabs.
ING and Alternative dark modes use medium-grey (`#666666`) input fields and dropdowns with white text.
Alternative dark mode uses dark-grey (`#333333`) inactive tabs and a black
selected tab, both with white text. The Dark checkbox sits beside the colour
scheme dropdown.
The ING palette uses `#FF6200` for the dark backgrounds, `#185A7B` for inactive
tabs and `#3C1280` for the selected tab, with white tab text,
`#4D0020` with white text for the File selection row, `#1E8700` for Help,
`#7724FF` for action buttons and `#FFE100` for popups.
The ING File selection row sits directly against the tabs, with a gap before
the tab content below.
Alternative keeps navy `#00008B`, green `#19D747` for Help/GO, navy primary buttons,
white ordinary buttons, yellow-green `#E9F37B` help popups, and the existing
light-yellow/light-blue message colours. PDF document content is not recoloured.
Windows Light and Windows Dark use the supplied Windows/Fluent-inspired reference
palettes for surfaces, controls, interaction states and status messages. Their
canvas/content colours are `#F5F5F5`/`#FFFFFF` and `#202020`/`#2B2B2B`, with blue
accents `#0F6CBD` and `#62ABF5`, respectively. These are fixed reference palettes,
not automatic Windows accent or contrast-theme detection. The Dark checkbox
reflects the selected Windows mode and is disabled for these two schemes;
switching back restores the saved ING/Alternative Dark preference. Open
page-selection tabs follow the selected Windows palette without recolouring PDF pages.
The supplied Windows Dark pressed primary-button pair (`#3D8ED9`/`#FFFFFF`) is
preserved exactly; its 3.46:1 contrast is below the 4.5:1 normal-text target.
All schemes have a full-width 1px divider directly below the tabs: dark in light
modes and light in dark modes.
**About > View changelog** opens a scrollable, themed popup with the bundled
release history. It works offline in installed copies; release packaging includes
the dated notes for the version being built.
The bundled QPDF works without configuration. Set **QPDF Folder** only when
you want to use another version, selecting the folder containing `qpdf.exe`.

## Implemented

- Settings (default tab): QPDF, Source and Output folders, missing-folder warnings, and the options for grid-view file selection, simplified interface and retaining Last Modified dates (options are saved in the browser)
- Insert & Extract: extract (page lists/ranges, `z`, `rN`, `odd`/`even`, All pages, Use as-is, separate pages, copy with pages removed) and add pages from file 2 to file 1 (start, end, before/after a page, optional file 2 copy with pages removed), with job counters
- Watermarks and QR: apply existing PDF templates or a custom-text watermark to all pages, or add a QR code to one selected page. Custom watermark templates use PDFsharp 6.2.4 (MIT) and the bundled DejaVu Sans Bold font. The first source page sets the text watermark template dimensions and angle.

Merge, Rotate, Multi-File and Attachments are also available in their respective tabs.

Multi-File uses the same standard, landscape, PowerPoint, custom-text and QR
watermark options as Watermarks and QR. Custom text is sized using each PDF's
first page; QR codes are sized and positioned using the selected page of each
PDF and are always overlaid. PDFs without that QR page are skipped and reported.
These options support subfolders, output copies, renaming, overwriting originals
and retaining Last Modified dates.
The Multi file watermarking job counter covers standard and custom-text batches;
Multi file QR codes has a separate persisted job counter.
The Multi-File Source Folder picker starts in the Settings Source Files folder
when no folder is selected. You can navigate to parent folders (including the
OneDrive folder and drive root); reopening starts in the currently selected folder.
Clearing the insertion source file deselects the Insert action. GO requires a
valid source folder and either a validated insertion file, a selected standard
watermark, non-empty custom text, or valid QR settings including an HTTP(S) link.
Selecting Insert clears the watermark choice. Clearing the Multi-File source
folder resets that tab's fields and selections. Clearing the file in Watermarks
and QR or Rotate resets that tab; clearing File 01 or File 02 in Insert & Extract
resets only that file's section. Simplified mode still uses overlay when its
hidden method controls are cleared.

Each tab has a **Reset Tabs** button beside Help (or in its heading if there is
no Help button). It is enabled while PDF viewer tabs are open and closes all PDF
viewers without resetting processing options or closing page-selection galleries.
Merge order starts at 1,2 (simplified) or 1,2,3,4,5 (advanced); choosing another
row's number swaps the two rows. Switching to simplified mode resets incompatible
orders to 1,2.

Run `.\src\PdfTool.App.Tests\Watermarks.Integration.ps1` from the repository root
for watermark/QR integration checks. It builds the app and uses temporary copies,
isolated settings and port 5187 (override with `-Port`); originals are not modified.
It also checks that duplicate launches exit cleanly and preserve staged dropped files.

Run `.\src\PdfTool.App.Tests\ReleaseGit.Integration.ps1` for release commit/push
checks. It uses temporary local Git repositories, not GitHub or the working tree.

## Notes

- Watermark PDFs are external files. Publishing copies PDFs from the repository's `Templates` folder into `templates` beside the app; keep the expected `watermark-<text>-<a4|16x9>-24pct.pdf` filenames when replacing a mark. PowerPoint-specific DRAFT, FOR REVIEW, FINAL and DESTROY use the same 16x9 templates as the landscape options. The NSIS installer takes these PDFs directly from `Templates`; for a manual NSIS build, refresh the application publish in `dist\PdfTool` first.
- The installer upgrades an existing per-user installation in place, retaining `pdfsettings.json` and backing up existing watermark PDFs under `%LOCALAPPDATA%\PDF Tool\Watermark Backups` before replacing built-in templates. It removes known obsolete template names, leaving other files alone, and blocks downgrades based on the registered installer version. Exit PDF Tool from its tray icon before upgrading.
- Run `.\Build-Release.ps1` from the repository root to publish a self-contained application, sign `PdfTool.App.exe`, build the installer and sign it. NSIS signs the uninstaller during compilation before embedding it; manual NSIS builds also require the signing certificate and timestamp server. The signed installer is written to `dist\PDFTool-Setup.exe`; existing published files are not used. NSIS is found on PATH or in the configured NSIS Portable location; pass `-NsisPath` to use another compiler. The script does not sign `createdump.exe`.
- Release packages include QPDF's `bin` folder and standalone `qpdf\LICENSE.txt` and `qpdf\NOTICE.txt` files, but omit its manuals, examples, headers and development libraries. About > Third-party components links to the [online QPDF documentation](https://qpdf.readthedocs.io/en/stable/). In-place upgrades leave any documentation from older installations untouched.
- After requesting a Copilot session summary, approve its changes before adding their notes to the changelog's `Unreleased` section. Choose `Patch` for fixes, `Minor` for backward-compatible features or `Major` for breaking changes.
- Run `.\Build-Release.ps1 -VersionChange Patch` (or `Minor` / `Major`) to increment the version. The default `None` builds the current version. After successful packaging and signing, the script updates the application and NSIS versions and moves approved notes into a dated release entry, leaving an empty `Unreleased` section. Failed builds do not increment source versions or consume release notes.
- Successful releases also commit and push to the current branch's configured upstream. The commit subject is the release version; its body contains the latest dated changelog entry. Use `-ChangelogEntries 4` to include the latest four entries instead. Git authentication, an upstream branch and synchronized local/remote history are required before building. Sign in through Git Credential Manager if authentication is requested.
- Automatic release commits include `src`, `Build-Release.ps1`, `Publish-ReleaseCommit.ps1`, `CHANGELOG.md` and `PDFTOOL-DIST.nsi`. Local settings, signing configuration, reference files and generated installers are not staged. Already-staged files outside this scope block the release without being unstaged. No empty commits, automatic merges or force-pushes are performed. If committing or pushing fails after packaging, the installer and source version changes remain available; an existing local commit is retained for review and manual push.
- The custom watermark uses a transparent PDF 1.4 page, blue-grey text (#607D8B) at 24% opacity, embedded DejaVu Sans Bold, and a centered diagonal layout. It uses 40° for A4-like pages and 28° for 16:9-like pages; longer text is automatically reduced to fit. The DejaVu font license is included in `Fonts\LICENSE`.
- The Watermarks and QR tab can overlay a Current version QR Code for an HTTP or HTTPS URL without embedded credentials on one selected page. Choose a corner or the centre and a square size of 5%, 10% or 15% of the shorter displayed page dimension, including for rotated or cropped pages. The size includes a white quiet zone; corner placements have a 2% margin around the code and caption. The caption `[Weblink to latest version]` is centred beneath the code in 8-point Arial, using the Windows font, which is not bundled with the app but is embedded in generated PDFs. QR codes use QRCoder 1.9.0 and PDFsharp 6.2.4 (both MIT); their notices are in `ThirdPartyNotices.txt`.
- Custom text rises from bottom-left to top-right. Temporary templates are uncompressed to avoid PDFsharp 6.2.4 Flate checksum warnings in QPDF.
- File pickers start in the Settings Source Files folder, but you can navigate
  to parent folders and select PDFs elsewhere for any operation. In grid view,
  choose **Browse folders (including parent folders)** to use folder navigation;
  the initial recursive PDF list remains rooted in Source Files. Existing-file
  and PDF-extension checks still apply to processing and viewing selected files.
- Set `PDFTOOL_SETTINGS` to use a different settings file (useful for testing).
- To add an operation: add a `MapPost` endpoint in `Program.cs` using `QpdfRunner`, and a tab in `wwwroot`.

## Visual page selection

The page-range fields in Extract, Insert from file 2, Rotate, and Multi-File Insert
have a **Select pages** button. Choose a valid source PDF first; the button opens
an extra tab inside PDF Tool with the application's navy/light-blue styling.
Both Insert & Extract page-range fields and their Select pages buttons remain
visible in simplified mode. Range boxes are 260 CSS pixels wide, capped to the
available row width. Switching modes preserves the File 02 page range.
Other advanced-only fields keep their existing simplified-mode visibility.

The gallery includes generation progress and errors, odd/even/all/none presets,
individual selection checkboxes outside the zoom area, landscape card layout,
shrinking, and a centered animated preview fitted to 80% of the screen.
The QPDF selection and Copy Selection controls share a toolbar with the page
selection checkboxes. Landscape changes the layout, not the PDF's orientation.

**Copy Selection** returns the QPDF range to the field that opened the tab and
switches back to that operation. It clears that field's All pages option but
preserves independent processing choices, including separate-page extraction.
It does not require clipboard permission. The source file and operation must
still match; stale selectors report an error rather than changing another file.
Selections cannot be returned when no pages are checked.
Existing page expressions are expanded using the same server-side `PageRange`
parser as processing, including `z`, `rN`, descending ranges, and odd/even filters.
The gallery returns unique pages in ascending order.

Page thumbnails are rendered in the browser with the locally bundled PDF.js
distribution; Inkscape is not required by the web app. The standalone
`pdf-pages.html` PoC and integrated selector both use the same PDF.js renderer.
