from openai import AsyncOpenAI
from anthropic import AsyncAnthropic
from app.core.config import settings

class LLMService:
    def __init__(self):
        self.openai_client = AsyncOpenAI(api_key=settings.openai_api_key) if settings.openai_api_key else None
        self.anthropic_client = AsyncAnthropic(api_key=settings.anthropic_api_key) if settings.anthropic_api_key else None

    async def refine_prompt(
        self,
        prompt: str,
        goal: str | None = None,
        style: str | None = None,
        provider: str | None = None,
        model: str | None = None
    ) -> tuple[str, int]:
        provider = provider or settings.default_llm_provider
        model = model or settings.default_model
        
        system_prompt = self._build_system_prompt(goal, style)
        user_prompt = f"Refine this prompt:\n{prompt}"
        
        if provider == "openai":
            return await self._call_openai(system_prompt, user_prompt, model)
        elif provider == "anthropic":
            return await self._call_anthropic(system_prompt, user_prompt, model)
        else:
            raise ValueError(f"Unsupported provider: {provider}")

    def _build_system_prompt(self, goal: str | None, style: str | None) -> str:
        parts = ["You are an expert at refining and improving prompts."]
        if goal:
            parts.append(f"The goal is: {goal}")
        if style:
            parts.append(f"Use a {style} style.")
        parts.append("Return only the refined prompt, no explanations.")
        return " ".join(parts)

    async def _call_openai(self, system_prompt: str, user_prompt: str, model: str) -> tuple[str, int]:
        if not self.openai_client:
            raise ValueError("OpenAI API key not configured")
        response = await self.openai_client.chat.completions.create(
            model=model,
            messages=[
                {"role": "system", "content": system_prompt},
                {"role": "user", "content": user_prompt}
            ],
            temperature=0.7,
            max_tokens=2048
        )
        content = response.choices[0].message.content
        tokens = response.usage.total_tokens
        return content, tokens

    async def _call_anthropic(self, system_prompt: str, user_prompt: str, model: str) -> tuple[str, int]:
        if not self.anthropic_client:
            raise ValueError("Anthropic API key not configured")
        response = await self.anthropic_client.messages.create(
            model=model,
            system=system_prompt,
            messages=[{"role": "user", "content": user_prompt}],
            temperature=0.7,
            max_tokens=2048
        )
        content = response.content[0].text
        tokens = response.usage.input_tokens + response.usage.output_tokens
        return content, tokens

llm_service = LLMService()