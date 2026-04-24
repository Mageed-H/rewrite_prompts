# API layer (`app/api`)

## Purpose

HTTP routing only: maps URLs to handlers, validates request bodies via Pydantic models, and returns HTTP-safe errors. No business rules beyond orchestration.

## Contents

| Module / symbol | Role |
|-----------------|------|
| `routes.router` | `APIRouter` mounted under `/api/v1` with `GET /health` and `POST /refine`. |
| `health_check` | Liveness probe for deployments and desktop clients. |
| `refine_prompt_endpoint` | Delegates refinement to `app.services.refine_facade.refine_prompt`. |

## Related

- Shared refine handler: `app.services.refine_facade`
- Schemas: `app.models.schemas`
