from datetime import datetime
from typing import Any, Optional

from pydantic import BaseModel, Field


class RefineRequest(BaseModel):
    prompt: str = Field(..., min_length=1, description="The prompt to refine")
    goal: Optional[str] = Field(None, description="The goal or purpose of the prompt")
    style: Optional[str] = Field(None, description="Desired style (concise, detailed, etc.)")
    provider: Optional[str] = Field(None, description="LLM provider (openai, anthropic)")
    model: Optional[str] = Field(None, description="Specific model to use")


class RefineResponse(BaseModel):
    request_id: str = Field(..., description="Correlation id for logs and clients")
    created_at: datetime = Field(..., description="UTC timestamp when the response was built")
    original_prompt: str
    refined_prompt: str
    provider: str
    model: str
    tokens_used: Optional[int] = None
    structured_output: Optional[dict[str, Any]] = Field(
        default=None,
        description="Machine-readable refinement payload (stub fills this in Phase 1)",
    )


class HealthResponse(BaseModel):
    status: str
    version: str
