from fastapi import APIRouter, HTTPException

from app.models.schemas import HealthResponse, RefineRequest, RefineResponse
from app.services.refine_facade import refine_prompt

router = APIRouter()


@router.get("/health", response_model=HealthResponse)
async def health_check() -> HealthResponse:
    return HealthResponse(status="ok", version="1.0.0")


@router.post("/refine", response_model=RefineResponse)
async def refine_prompt_endpoint(request: RefineRequest) -> RefineResponse:
    try:
        return await refine_prompt(request)
    except ValueError as e:
        raise HTTPException(status_code=400, detail=str(e)) from e
    except Exception as e:  # noqa: BLE001 — boundary: return safe API error
        raise HTTPException(status_code=500, detail="Internal error during refinement") from e
