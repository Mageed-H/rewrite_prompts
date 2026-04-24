"""Stub refinement: returns structured JSON until LLM integration is enabled."""

from __future__ import annotations

import json
import uuid
from datetime import datetime, timezone

from app.models.schemas import RefineRequest, RefineResponse


def build_stub_refine_response(request: RefineRequest) -> RefineResponse:
    """Echo input as a structured payload plus a pretty-printed `refined_prompt` for UI preview."""
    rid = str(uuid.uuid4())
    now = datetime.now(timezone.utc)
    structured: dict = {
        "schema_version": 1,
        "status": "awaiting_llm",
        "input": {
            "iraqi_text": request.prompt,
            "goal": request.goal,
            "style": request.style,
        },
        "output_placeholder": {
            "refined_prompt": request.prompt,
            "notes": "Replace this block with LLM output when wired.",
        },
    }
    refined_preview = json.dumps(structured, ensure_ascii=False, indent=2)
    return RefineResponse(
        request_id=rid,
        created_at=now,
        original_prompt=request.prompt,
        refined_prompt=refined_preview,
        provider="stub",
        model="pending",
        tokens_used=None,
        structured_output=structured,
    )
