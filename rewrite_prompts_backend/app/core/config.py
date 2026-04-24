from pydantic_settings import BaseSettings
from typing import Optional


class Settings(BaseSettings):
    openai_api_key: Optional[str] = None
    anthropic_api_key: Optional[str] = None

    secret_key: str = "your-secret-key-change-in-production"
    algorithm: str = "HS256"
    access_token_expire_minutes: int = 30

    default_llm_provider: str = "openai"
    default_model: str = "gpt-4"

    # Phase 1: echo structured JSON until LLM keys are configured.
    refine_use_stub: bool = True

    class Config:
        env_file = ".env"


settings = Settings()
