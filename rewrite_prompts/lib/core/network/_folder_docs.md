# API / network (`core/network`)

## Purpose

Shared HTTP client configuration for all features: base URL, timeouts, retries, and typed JSON helpers (**DRY**).

## Contents

| Module | Role |
|--------|------|
| `api_client.dart` | Wraps `Dio` with `postJson` returning `Map<String, dynamic>`. |
| Feature wiring | `features/prompt_refiner/presentation/providers/prompt_refiner_providers.dart` defines `dioProvider` and `_RetryInterceptor`. |

> Note: `Dio` and retry logic currently live beside Riverpod providers for Phase 1; move into this folder if multiple features share HTTP setup.
