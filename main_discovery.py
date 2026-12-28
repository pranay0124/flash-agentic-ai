"""
Flash Discovery Service - Entry Point

This is the main entry point for the Discovery service when running
in shared codebase mode with agentic-ai.

Usage:
    Set SERVICE_TYPE=discovery in environment to run this service (API only).
    Set SERVICE_TYPE=discovery-consumer to run SQS consumers separately.
"""

import logging
from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

import os

from opentelemetry import trace
from opentelemetry.instrumentation.langchain import LangchainInstrumentor
from app.otel.otel_config import ThreadIdSpanProcessor

# Add ThreadIdSpanProcessor to existing TracerProvider (set by CLI in entrypoint.sh)
# This adds threadId attribute to all spans for correlation
provider = trace.get_tracer_provider()
if hasattr(provider, "add_span_processor"):
    provider.add_span_processor(ThreadIdSpanProcessor())

# Instrument LangChain/LangGraph (manual call required - not auto-discovered by CLI)
if os.getenv("OTEL_LANGCHAIN_INSTRUMENTATION_ENABLED", "true").lower() == "true":
    LangchainInstrumentor().instrument()

from discovery.app.api.router import api_router

logger = logging.getLogger(__name__)


@asynccontextmanager
async def lifespan(app: FastAPI):
    from conversational_agent.services.lifecycle import (
        AgentRuntimeState,
        shutdown_agent_service,
        warmup_agent_service,
    )

    app.state.agent_runtime = AgentRuntimeState()
    await warmup_agent_service(
        app.state.agent_runtime, reason="startup", raise_on_failure=False
    )
    try:
        yield
    finally:
        await shutdown_agent_service(app.state.agent_runtime)


def create_app() -> FastAPI:
    app = FastAPI(
        title="Flash Discovery API",
        version="1.0.0",
        lifespan=lifespan,
    )

    app.add_middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    app.include_router(api_router)
    return app


app = create_app()

if __name__ == "__main__":
    import uvicorn

    uvicorn.run("main_discovery:app", host="0.0.0.0", port=8001, reload=True)
