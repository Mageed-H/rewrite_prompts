# Theme (`core/theme`)

## Purpose

Central **light / dark** `ThemeData` and shared theme-mode state. Colors come from `ColorScheme.fromSeed` (Material seed swatches only — no app-level hex literals).

## Contents

| Module | Role |
|--------|------|
| `theme.dart` | `AppTheme.light()` / `AppTheme.dark()` and `themeModeProvider` (`StateProvider<ThemeMode>`). |

## Related

- Entry: `lib/main.dart` applies `theme`, `darkTheme`, and `themeMode`.
