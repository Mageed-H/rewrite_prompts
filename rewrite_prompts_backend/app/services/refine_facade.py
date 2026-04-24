"""Single entry for /refine: stub (Phase 1) or live LLM when configured."""

from __future__ import annotations

import uuid
from datetime import datetime, timezone

from app.core.config import settings
from app.models.schemas import RefineRequest, RefineResponse
from app.services.llm_service import llm_service
from app.services.refine_stub import build_stub_refine_response


async def refine_prompt(request: RefineRequest) -> RefineResponse:
    if settings.refine_use_stub:
        return build_stub_refine_response(request)

    provider = request.provider or settings.default_llm_provider
    model = request.model or settings.default_model
    refined_prompt, tokens = await llm_service.refine_prompt(
        prompt=request.prompt,
        goal=request.goal,
        style=request.style,
        provider=provider,
        model=model,
    )
    now = datetime.now(timezone.utc)
    return RefineResponse(
        request_id=str(uuid.uuid4()),
        created_at=now,
        original_prompt=request.prompt,
        refined_prompt=refined_prompt,
        provider=provider,
        model=model,
        tokens_used=tokens,
        structured_output=None,
    )
