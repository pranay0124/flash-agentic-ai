from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from apscheduler.schedulers.asyncio import AsyncIOScheduler
from opentelemetry.instrumentation.langchain import LangchainInstrumentor

from app.api.router import api_router
from app.consumers.consumer_manager import ConsumerManager
from app.middleware.case_transform import CamelCaseJSONResponse
from app.services.workflow_event_publisher import WorkflowEventPublisher
from app.services.manage_sitemaps import run_sitemap_generation
import asyncio

from app.jobs.adnet_runner import PeriodicAdnetRunner
from opentelemetry import trace
from app.otel.otel_config import ThreadIdSpanProcessor
import os
import json

# Add ThreadIdSpanProcessor to existing TracerProvider (set by CLI in entrypoint.sh)
# This adds threadId attribute to all spans for correlation
provider = trace.get_tracer_provider()
if hasattr(provider, 'add_span_processor'):
    provider.add_span_processor(ThreadIdSpanProcessor())

# Instrument LangChain/LangGraph (manual call required - not auto-discovered by CLI)
if os.getenv("OTEL_LANGCHAIN_INSTRUMENTATION_ENABLED", "true").lower() == "true":
    LangchainInstrumentor().instrument()
# Instrument Google GenAI SDK (captures all google.genai client.models.generate_content calls)
# GoogleGenAiSdkInstrumentor().instrument()
# Global consumer manager instance
consumer_manager = ConsumerManager()

workflow_event_publisher = WorkflowEventPublisher()
def load_adnet_config():
    config_str = os.getenv("ADNET_JOB_CONFIG")
    if not config_str:
        raise ValueError("ADNET_JOB_CONFIG env variable not set")
    return json.loads(config_str)

adnet_job_config = load_adnet_config()

is_cron_enabled_path = os.getenv("IS_CRON_ENABLED_PATH", "true")


if is_cron_enabled_path == "true":
    adnet_runner = PeriodicAdnetRunner(
        interval_seconds=adnet_job_config["interval_seconds"],
        lock_key=adnet_job_config["lock_key"],
        lock_ttl_seconds=adnet_job_config["lock_ttl_seconds"],
        run_on_start=adnet_job_config["run_on_start"],
        startup_jitter_seconds=adnet_job_config["startup_jitter_seconds"],
    )


@asynccontextmanager
async def lifespan(app: FastAPI):
    scheduler = None

    # Startup
    if is_cron_enabled_path == "true":
        await consumer_manager.start_consumers()
        scheduler = AsyncIOScheduler()
        scheduler.add_job(run_sitemap_generation, "interval", hours=168)
        scheduler.start()
        await adnet_runner.start()

    yield  # This must ALWAYS execute, regardless of conditions

    # Shutdown
    if is_cron_enabled_path == "true":
        await consumer_manager.stop_consumers()
        if scheduler:
            scheduler.shutdown()


def create_app() -> FastAPI:
    app = FastAPI(
        title="Agentic AI API",
        version="1.0.0",
        default_response_class=CamelCaseJSONResponse,
        lifespan=lifespan
    )

    # Add CORS middleware
    app.add_middleware(
        CORSMiddleware,
        allow_origins=["*"],  # Adjust this in production
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    # Include API router
    app.include_router(api_router)

    return app


app = create_app()

if __name__ == "__main__":
    import uvicorn
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
