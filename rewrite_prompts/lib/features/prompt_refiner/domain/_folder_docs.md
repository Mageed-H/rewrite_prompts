# Domain layer (`features/prompt_refiner/domain`)

## Purpose

Pure business rules: entities and use cases. **No** Flutter widgets, **no** `BuildContext`, **no** HTTP imports.

## Contents

| Path | Role |
|------|------|
| `entities/prompt_entity.dart` | Immutable refinement result used by presentation. |
| `usecases/refine_prompt_usecase.dart` | `RefinePromptUseCase` — orchestrates the data source into an entity. |

## Related

- Data: `../data/datasources/prompt_remote_datasource.dart`
- Presentation: `../presentation/providers/prompt_refiner_providers.dart`
