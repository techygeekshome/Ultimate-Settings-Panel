# Changelog

All notable changes to Ultimate Settings Panel are documented here.
This project loosely follows [Keep a Changelog](https://keepachangelog.com/) and [Semantic Versioning](https://semver.org/).

## [8.1.0] - 2027-01-02

### Added
- **Guides**, in the top bar: five articles on our website that suit this app. The list is
  built in, and a page opens in your browser only when you click it.
- **See what's new**, shown once after an update. It opens this app's page on our website.

### Changed
- Links to our website say which app they came from, so we can count visits. They say nothing
  about you, and the app itself sends nothing.

---
## [8.0.4] - 2026-08-29

### Removed
- **Java 8 MSI Installers has gone from the About box.** It is not one of ours - it is a
  repackaging of Oracle's installers - and listing it under "More from TechyGeeksHome"
  implied otherwise. It should never have been there.

### Changed
- The rest of the range in the About box is now a two-column grid of buttons, one per app,
  each opening that app's page on techygeekshome.info rather than a repository. AppGeek,
  CleanGeek, DiskGeek, DriverGeek and PDFGeek; Ultimate Settings Panel still leaves itself
  out, because an app does not advertise itself.
- Five apps is an odd number, so an "All our code on GitHub" button takes the spare cell and
  the grid squares off. If the count ever turns even that button drops underneath at full
  width, coloured, instead - so the block reads as finished either way.

---
## [8.0.3] - 2026-08-28

### Fixed
- **Every Run button did nothing but say "run bridge unavailable".** The panel launches things
  by calling `window.uspRun`, which the Go shell hands to the page - and the shell never
  registered it, so on 8.0.1 and 8.0.2 no card on any screen could launch anything. The bind is
  back, with a launcher that handles the three kinds of card: a URI Windows opens for itself
  (`ms-settings:`, `microsoft-edge:`, `https:`), a console tool whose output is the point
  (`ipconfig /flushdns`, `gpresult /r`, `sfc /scannow`) which now keeps its window open instead
  of closing before it can be read, and everything else - GUI tools, `.msc` consoles, `.cpl`
  applets and Office switches. Reported in
  [#6](https://github.com/techygeekshome/Ultimate-Settings-Panel/issues/6).

## [8.0.2] - 2026-08-27

### Fixed
- **The app showed the wrong version number.** The title bar read the real build number from
  the Go code; the header, the footer and the About box did not - the version was written into
  the HTML by hand in three places and none of them was updated for 8.0.1, so the app said
  8.0.0 while its own title bar said 8.0.1. There is now one version value per file, and the
  desktop build takes it from the binary so it cannot drift again.
- The README described the app it replaces as "the original C#/WinForms program from 2020".
  2020 is when the *last* WinForms version shipped; the original was first released in
  **August 2014**.

### Added
- **More from TechyGeeksHome** in the About box - the rest of the free range, one line each,
  opening in the browser. Ultimate Settings Panel is not in its own list.

## [8.0.1] - 2026-08-24

### Changed
- The update check no longer runs when the app starts. It now asks GitHub for the latest
  release only when you press the button, which is what the README always said it did.
- Source published, and builds are now produced by CI from that source rather than compiled
  by hand and uploaded.

## [8.0.0] - 2026-08-07

A complete, ground-up reimagining of the Ultimate Settings Panel: a native Windows app **and** a portable web app, replacing the original C# / WinForms program.

### Added
- **Native Windows app** (`Ultimate Settings Panel.exe`) - renders the panel in a Microsoft Edge **WebView2** window (Chromium) and launches tools through a small JavaScript-Go bridge (`window.uspRun`). Every item has a real **Run** button. No install, Windows 10 & 11.
- **Web app** (`index.html`) - a single self-contained HTML/CSS/JavaScript file. No install, no dependencies, works offline and on any device.
- **Instant search** across names, descriptions and the underlying commands (`/` to focus, `Esc` to clear in the web version).
- New **Windows 11 Settings** category - ~70 `ms-settings:` deep links that open the real Settings pages directly.
- New **Terminal & Shell** category - Windows Terminal, PowerShell 7 (`pwsh`) and `winget` app-management commands.
- Modern **diagnostics** - `sfc /scannow`, `DISM .../RestoreHealth`, `powercfg /batteryreport`, `powercfg /energy`, Wi-Fi report, Winsock and TCP/IP reset, and more.
- **Favourites** (saved locally), **light / dark theme** with system detection, **Copy** and **.bat export** (web version).
- 250+ items across 13 categories in total.

### Changed
- All TechyGeeksHome links updated from the old `blog.techygeekshome.info` domain to `techygeekshome.info` (slugs unchanged).
- Twitter links updated to **X** (`x.com`).
- Dead telnet "tricks" replaced with living web equivalents (ASCIImation Star Wars, Telehack, `wttr.in`).
- Internet Explorer entries replaced with Microsoft Edge (including IE mode).

### Fixed
- **Windows Terminal (admin)** now actually elevates (`Start-Process wt -Verb RunAs`) instead of launching a normal `wt`.

### Removed
- **Google Analytics** tracking - Universal Analytics was permanently shut down in July 2023. The app now collects nothing.
- **Internet Explorer** launchers - IE was retired by Microsoft in 2022.
- **Google+** links - the service was discontinued.
- The unused COM `PlaLibrary` reference and the old blog-hosted XML updater from the original app.

### Security
- The desktop app no longer uses `mshta` or drops a script to a temporary folder, avoiding the "living-off-the-land" pattern that anti-virus/EDR heuristics flag.

---

## [6.6] - 2020-03

The final release of the original C# / WinForms application (.NET Framework 4.8).

- Minor code tidy-up.
- Minor bug fixes.
- Slight GUI design change.
