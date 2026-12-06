# maharajah_shared_ui

The visual base shared by the Akhara app ([Villi14/akhara](https://github.com/Villi14/akhara))
and the Maharajah app: theme and colours, board themes, icons, board frame, buttons,
segmented control, dialogs, the screen header, the theme / board / language pickers, and
their strings (16 languages, `l10n/`).

Screens, models and app logic stay in each app.

## Depending on it

```yaml
dependencies:
  maharajah_shared_ui:
    git:
      url: https://github.com/Villi14/maharajah_shared_ui.git
      ref: v0.1.0
```

To work on the package and an app together, put the checkout beside the app's repo and
add a `pubspec_overrides.yaml` (kept out of git) to the app:

```yaml
dependency_overrides:
  maharajah_shared_ui:
    path: ../../maharajah_shared_ui
```

## Using it

An app provides, above `MaterialApp` / `CupertinoApp`:

- its model as an `AppearanceModel` (theme, board theme, language), e.g.
  `ChangeNotifierProvider<AppearanceModel>.value(value: appModel)`;
- a `SharedUiHost` (the app's Settings and Docs pages, the board preview of the
  pickers): `Provider<SharedUiHost>.value(value: …)`;
- `SharedLocalizations.delegate` among its localization delegates.

The widgets load assets (`assets/textures/…`, `assets/images/boards/…`) and the
`Montserrat` font from the app itself: each app ships them.

Strings: edit `l10n/shared_*.arb`, then `flutter gen-l10n`.

Releases are tags (`v0.1.0`, …); an app moves to a new one by changing its `ref`.

## Licence

Copyright (C) 2024-2026 Oleksandr Velykotskyi. GNU General Public License, version 3 or
(at your option) any later version (`LICENSE`).
