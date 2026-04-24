# Models (`app/models`)

## Purpose

Pydantic schemas for request validation and response serialization. This layer must stay free of side effects (no DB or HTTP calls).

## Contents

| Module / symbol | Role |
|-----------------|------|
| `schemas.RefineRequest` | Incoming body for `POST /refine` (and `/api/v1/refine`). |
| `schemas.RefineResponse` | Structured API response including `request_id`, `created_at`, optional `structured_output`. |
| `schemas.HealthResponse` | Minimal health payload. |
