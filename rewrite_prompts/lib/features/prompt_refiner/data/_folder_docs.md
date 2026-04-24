# Data layer (`features/prompt_refiner/data`)

## Purpose

Implements the **outer ring** of Clean Architecture: remote APIs, DTO parsing, and (later) local persistence. Depends on `core/network` and maps JSON → domain-ready models.

## Contents

| Path | Role |
|------|------|
| `datasources/prompt_remote_datasource.dart` | Calls `POST /refine` via `ApiClient`. |
| `models/prompt_model.dart` | `PromptModel.fromJson` — tolerant parsing for backend fields (`request_id`, `created_at`, …). |

## Related

- Domain: `../domain/usecases/refine_prompt_usecase.dart`
- Network client: `../../../core/network/api_client.dart`
