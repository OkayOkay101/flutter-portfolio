# Flutter Portfolio Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: superpowers:subagent-driven-development. Steps use checkbox (`- [ ]`) syntax.

**Goal:** Fuse the coursework Flutter projects into one offline Android portfolio app with 23 feature pages.

**Architecture:** One app. A registry of `FeatureEntry` drives the home menu. Each category owns `lib/features/<category>/` and exports one list. Anything that touches a platform plugin sits behind an injectable interface so every page pumps in a host widget test.

**Tech Stack:** Flutter 3.50.1 (`C:\Users\Smart\.tools\flutter`), gen-l10n (ARB, `en` + `th`), shared_preferences, sqflite (+ sqflite_common_ffi for tests), flame, one audio plugin, webview_flutter.

**Spec:** `docs/superpowers/specs/2026-11-29-flutter-portfolio-design.md`

## Global Constraints
- Android only. Package id `com.example.flutter_portfolio`, project name `flutter_portfolio`.
- No external sources: no `http://`/`https://` URL in `lib/`, no `package:http`, no map SDK, no GPS permission, no `INTERNET` permission in the release manifest.
- Never copy API keys, tokens, passwords, `badCertificateCallback`, or PHP into this repo.
- App name `Flutter Portfolio`, no personal names. No student IDs anywhere in the repo.
- Every user-visible string comes from ARB, in both `app_en.arb` and `app_th.arb`. Keys are prefixed with the feature id (camelCase).
- One shared theme. No nested `MaterialApp`. Features never import other features.
- Pure logic lives in plain Dart files with no Flutter widget import, and is tested first (TDD).
- Each database feature uses its own database file name.
- Source folders under `C:\Users\Smart\Documents\Flutter-Programs\` (outside `app-main`) are read-only.
- Keep the original behaviour of each source program; fix bugs found, and list every behaviour change in the task report.
- Never edit a test to make it pass; fix the cause.

## Review Focus
- Empty, non-numeric, negative, or huge input in any form: shows a validation message, never throws.
- Leaving a page while a timer, game loop, mock delay, or audio is running: everything is disposed, no `setState` after dispose.
- Small screen (360×640) and open keyboard: no RenderFlex overflow.
- Switching language: every visible string changes, no leftover hard-coded text.
- Reopening a database page: saved rows persist, no duplicate seed data.

## Shared interfaces (created in Task 1)
```dart
// lib/app/feature.dart
enum FeatureCategory { tools, games, localData, mockApi, maps, media, basics }
class FeatureEntry {
  const FeatureEntry({required this.id, required this.category, required this.icon,
    required this.title, required this.summary, required this.sources, required this.builder});
  final String id;
  final FeatureCategory category;
  final IconData icon;
  final String Function(AppLocalizations l10n) title;
  final String Function(AppLocalizations l10n) summary;
  final List<String> sources; // original project folder or file names
  final WidgetBuilder builder; // returns a Scaffold with its own AppBar
}
// lib/app/l10n_ext.dart   -> extension on BuildContext: AppLocalizations get l10n
// lib/app/widgets.dart    -> MockDataBanner(), ErrorRetry({message, onRetry})
// lib/app/db.dart         -> Future<Database> openAppDatabase(fileName, {version, onCreate}); tests set appDatabaseFactoryOverride
// lib/app/l10n_ext.dart also exports appLocalizationsDelegates. All UI code imports package:material_ui/material_ui.dart, never package:flutter/material.dart.
// lib/features/<dir>/<dir>_features.dart -> final List<FeatureEntry> <name>Features
// test/support/pump_feature.dart -> Future<void> pumpFeature(WidgetTester, FeatureEntry, Locale)
```
Category dirs and list names: `tools/toolFeatures`, `games/gameFeatures`, `local_data/localDataFeatures`, `mock_api/mockApiFeatures`, `maps/mapFeatures`, `media/mediaFeatures`, `basics/basicsFeatures`.

## Review ruling
INSTRUCTIONS.md (T2) asks for one isolated diff reviewer; that overrides the skill's per-task reviewer. The controller checks each task diff and reruns checks itself; one fresh reviewer covers the whole branch (Task 7).

### Task 1: Foundation (controller)
**Files:** Create `lib/main.dart`, `lib/app/{app,feature,registry,theme,settings,home_page,about_page,l10n_ext,widgets,db}.dart`, `lib/l10n/app_{en,th}.arb`, seven empty `*_features.dart`, `test/support/pump_feature.dart`, `test/app_test.dart`, `test/registry_smoke_test.dart`. Delete root `main.dart` (kept in the first commit).
- [ ] Tests first: home lists categories; language switch changes the title and persists; smoke test pumps every registry entry in `en` and `th` at 360×640 with no exception.
- [ ] `flutter analyze` and `flutter test` pass; commit.

### Task 2: Tools (`bmr`, `spam`, `sorting`, `queue`)
Sources: `app-main` original (git `1c0e3d5:main.dart`), `appmain2`, lab `MYTDEE.dart`, `f_spamdetector`, `f_sortingalgorithms`, `f_bst`.
**Produces:** `double harrisBenedictBmr({required bool male, required double weightKg, required double heightCm, required int age})`.
- [ ] Test first: male 70 kg, 175 cm, 25 y = `66 + 13.7*70 + 5*175 - 6.8*25` = 1730.0; female 60 kg, 165 cm, 30 y = `655 + 9.6*60 + 1.8*165 - 4.7*30` = 1387.0. Activity factors 1.2, 1.375, 1.55, 1.7, 1.9.
- [ ] Logic tests for spam detection, each sorting algorithm (result sorted, input permutation kept), circular queue (full, empty, wrap-around).

### Task 3: Games (`puzzle`, `guess`, `tap`, `bullethell`, `flame`)
Sources: `puzzlegame`, `guessthenumber`, `flutter_game_1`, `flutter_bullethell_1`, `f_lol_like`.
- [ ] Logic tests: generated puzzles are solvable; guess hints and attempt limit; tap timer ends at 0 and score stops.
- [ ] Flame games build in the smoke test and stop on dispose.

### Task 4: Local data (`tasks`, `contacts`, `inventory`)
Sources: `f_sqflite`, lab `group_menage.dart` + `database_helper.dart`, `flutter_application_4`, `f_sqlflite`, `f_sqlf_test`, `f_sqlftest_2`, `sqlite_practice`.
**Databases:** `portfolio_tasks.db`, `portfolio_contacts.db`, `portfolio_inventory.db`; stores open through `appDatabaseFactory`.
- [ ] Store tests with `sqflite_common_ffi`: create, read, update, delete, persist after reopen; parameterised queries only.

### Task 5: Mock API, map, media (`restTasks`, `albums`, `aiText`, `mapDemo`, `music`)
Sources: `f_php_api`, `f_php_api2`, `f_php_app3`, `aitest` (do not copy its token), `f_apicrud`, `f_googlemaps*`, `f_locationapi`, `musicplayer`, `musicplaytest`.
- [ ] Repository interface + in-memory mock with injectable delay; tests for CRUD, error then retry.
- [ ] Offline map drawn with `CustomPainter`; tests for lat/lng ↔ screen projection round trip; mock current location.
- [ ] Self-generated WAV asset (script in `tool/`); audio behind an injectable interface.

### Task 6: Flutter basics (`basicsState`, `basicsLayout`, `basicsNavigation`, `basicsForms`, `basicsClock`, `basicsHtml`)
Sources: listed per row in the spec table.
- [ ] Widget tests: counters, data passed to the next page and back, form validation, saved input persists, login success and failure with demo credentials shown on screen, HTML text escaped before rendering. WebView behind an injectable builder.

### Task 7: Review
- [ ] One fresh reviewer on `git diff 1c0e3d5..HEAD` against spec + Global Constraints + Review Focus; verify each finding; fix; rerun all checks.

### Task 8: Verify on emulator
- [ ] `flutter build apk --debug` and `--release`; check merged release manifest has no `INTERNET`; open all 23 pages on an emulator in both languages; screenshots in `outputs/`.

### Task 9: Docs and push
- [ ] Load documentation skills from Library Router (one must be `github-docs`); write `README.md` and repo description.
- [ ] Secret scan of the full git history; create **private** repo; push `main`; confirm visibility is `PRIVATE`.
