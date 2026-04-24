# Presentation layer (`features/prompt_refiner/presentation`)

## Purpose

UI, navigation shell, and Riverpod wiring. Observes async refinement state and surfaces errors with `SnackBar` / dialogs.

## Contents

| Path | Role |
|------|------|
| `screens/main_shell_screen.dart` | Desktop **sidebar** (`NavigationRail`) + main workspace (input, Refine, preview card). |
| `providers/prompt_refiner_providers.dart` | `dio` + `ApiClient` + use case + `PromptRefinerNotifier` (`AutoDisposeAsyncNotifier`). |
| `widgets/prompt_input_field.dart` | RTL multiline input styled by theme. |
| `widgets/refine_action_button.dart` | Primary **Refine** control with `flutter_animate` when idle. |
| `widgets/refined_prompt_dialog.dart` | Modal preview + **Copy to clipboard**. |
| `widgets/refined_prompt_card.dart` | Inline preview of last successful refinement. |

## Related

- App theme / brightness: `../../../core/theme/theme.dart`
- Domain use case: `../../domain/usecases/refine_prompt_usecase.dart`
