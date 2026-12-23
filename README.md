# maharajah_shared_ui

The visual base shared by the Akhara app ([Villi14/akhara](https://github.com/Villi14/akhara))
and the Maharajah app: theme and colours, board themes, icons, board frame, buttons,
segmented control, dialogs, the screen header, the evaluation graph, the piece sets, the theme /
board / piece / language pickers, and their strings (16 languages, `l10n/`).

Screens, models and app logic stay in each app.

## Depending on it

```yaml
dependencies:
  maharajah_shared_ui:
    git:
      url: https://github.com/Villi14/maharajah_shared_ui.git
      ref: v0.4.2
```

To work on the package and an app together, put the checkout beside the app's repo and
add a `pubspec_overrides.yaml` (kept out of git) to the app:

```yaml
dependency_overrides:
  maharajah_shared_ui:
    path: ../../maharajah_shared_ui
```

While it is there, `pub get` (the IDE runs it too) writes the path into the app's
`pubspec.lock`: delete the override and run `flutter pub get` again before committing.

## Using it

An app provides, above `MaterialApp` / `CupertinoApp`:

- its model as an `AppearanceModel` (theme, board theme, piece set, language), e.g.
  `ChangeNotifierProvider<AppearanceModel>.value(value: appModel)`;
- a `SharedUiHost` (the app's Settings and Docs pages, the board preview of the
  pickers): `Provider<SharedUiHost>.value(value: …)`;
- `SharedLocalizations.delegate` among its localization delegates.

The package brings its own assets: the backdrop and border textures
(`assets/textures/`), the wooden boards (`assets/images/boards/`) and the piece sets
(`assets/images/pieces/`: Classic Gradient, Classic, Noto Gradient, Noto; king to pawn,
archbishop, chancellor, amazon; keys from `pieceThemeAssetPath`), loaded as
`packages/maharajah_shared_ui/assets/…`. The `Montserrat` font is in `lib/fonts/`;
an app declares it in its `pubspec.yaml`, keeping the family name its text styles use:

```yaml
flutter:
  fonts:
    - family: Montserrat
      fonts:
        - asset: packages/maharajah_shared_ui/fonts/Montserrat-Regular.ttf
        - asset: packages/maharajah_shared_ui/fonts/Montserrat-Bold.ttf
          weight: 700
```

Each app keeps its own logo and app icon.

Strings: edit `l10n/shared_*.arb`, then `flutter gen-l10n`.

Tests: `flutter test` (theme and label contrast, buttons, segmented control, banners,
dialog backdrop and keyboard, language and piece set pickers, piece sets, board themes,
the screen header and its scaling, wide layout, icons, evaluation graph), with
`test/helpers/test_harness.dart` standing in for an app's model and pages.

Releases are tags (`v0.1.0`, …); an app moves to a new one by changing its `ref`.

## Licence

Copyright (C) 2024-2026 Oleksandr Velykotskyi. GNU General Public License, version 3 or
(at your option) any later version (`LICENSE`).

The textures and board images are the author's own, under the same licence. Montserrat:
SIL Open Font License 1.1 (`lib/fonts/OFL.txt`). Classic and Classic Gradient pieces: derived
from Cburnett's SVG chess pieces (Wikimedia Commons), 3-clause BSD (`LICENSE.txt` beside
them); Noto and Noto Gradient: The Noto Project Authors, SIL Open Font License 1.1
(`OFL.txt` beside them).
