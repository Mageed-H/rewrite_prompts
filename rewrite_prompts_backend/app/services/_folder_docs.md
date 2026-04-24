# Services layer (`app/services`)

## Purpose

Application business logic and integrations (LLM clients, stub pipeline). Called by API routes; keeps FastAPI handlers thin.

## Contents

| Module / symbol | Role |
|-----------------|------|
| `refine_facade.refine_prompt` | Chooses stub vs live LLM using `settings.refine_use_stub`; builds `RefineResponse`. |
| `refine_stub.build_stub_refine_response` | Phase 1 echo: structured JSON + pretty-printed `refined_prompt` for UI. |
| `llm_service.LLMService` | OpenAI / Anthropic refinement (used when `refine_use_stub` is false). |
| `llm_service.llm_service` | Shared singleton instance. |

## Related

- Settings: `app.core.config.settings`
- Request/response models: `app.models.schemas`
