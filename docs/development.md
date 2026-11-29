# Development notes

## How a page is added
1. Add strings to `lib/l10n/app_en.arb` and `lib/l10n/app_th.arb`, prefixed with the page id.
2. Put the code in `lib/features/<category>/` and add a `FeatureEntry` to that folder's `*_features.dart`. The home menu and the About page read the registry in `lib/app/registry.dart`.
3. If the page needs a platform plugin, put it behind an interface and add a fake in `test/support/test_overrides.dart`. `test/registry_smoke_test.dart` opens every page in both languages at 360×640.

UI code imports `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`.

## What was changed from the coursework
- The female BMR constant was `665`; it is now `655`, matching the original Harris-Benedict equation (655.0955, rounded).
- Calls to a university web server, Google Maps, a text generation API, sample photo and music URLs were replaced with local mock data and a generated melody.
- API keys, tokens, passwords, PHP files and code that skipped TLS certificate checks were not copied.
- Student IDs and prefilled personal details were removed or replaced with fictional samples.
- The spam detector now matches phrases regardless of case and punctuation.
- The number guessing game allows ten tries. The addition exercise no longer accepts negative numbers.

## Verification (2026-11-29)
- `flutter analyze` reported no issues and `flutter test` passed 440 tests before the app was renamed.
- The release APK of that commit has no `INTERNET` permission.
- On an Android 16 (API 36) emulator with three-button navigation, all 23 pages opened in English and in Thai, with no error pattern found in logcat.
- On the same emulator: an inventory row survived an app restart, the melody played, and the WebView showed typed text.

- After the rename, `flutter test` passed 578 tests, including 138 that open every page in both languages in dark mode, at 640×360 landscape, and with 2× text. They check only the first view of each page.
- On the same emulator with the renamed release APK: a task, a contact and a group survived a force-stop. The home, BMR, sliding puzzle, tasks and contacts pages were checked by screenshot in English in dark mode, landscape and 2× font. At 2× font the BMR page title is cut off with an ellipsis.

Not tested: a physical phone, Android versions other than 16, and the other 19 pages by screenshot in those three display modes.

## Known limits
- If Android takes audio focus away (for example another app starts playing), the music page can still show "Playing".
- The spam detector only checks English wording.
- Sample and seed records are English in both languages.
- Mock API and map data reset when the app closes.
