from fastapi import FastAPI, HTTPException

from app.api import routes
from app.models.schemas import RefineRequest, RefineResponse
from app.services.refine_facade import refine_prompt

app = FastAPI(
    title="Rewrite Prompts API",
    description="API for refining Iraqi dialect text into structured AI prompts",
    version="1.0.0",
)

app.include_router(routes.router, prefix="/api/v1", tags=["api-v1"])


@app.post("/refine", response_model=RefineResponse, tags=["refine"])
async def refine_root(request: RefineRequest) -> RefineResponse:
    """Top-level refine endpoint (same behavior as POST /api/v1/refine)."""
    try:
        return await refine_prompt(request)
    except ValueError as e:
        raise HTTPException(status_code=400, detail=str(e)) from e
    except Exception as e:  # noqa: BLE001
        raise HTTPException(status_code=500, detail="Internal error during refinement") from e
