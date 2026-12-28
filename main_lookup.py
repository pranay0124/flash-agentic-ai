"""
Lookup Module - FastAPI Application Entry Point

This is the main entry point for the Lookup service.
Runs both the API and SQS consumer in the same deployment.

Usage:
    # Development
    uvicorn main_lookup:app --reload --host 0.0.0.0 --port 8002

    # Production (via entrypoint.sh)
    SERVICE_TYPE=lookup ./entrypoint.sh

The SQS consumer starts automatically if LOOKUP_SQS_QUEUE_NAME is configured.
"""
import asyncio
import logging
import os
import sys
from contextlib import asynccontextmanager
from typing import Optional

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

# Add project root to path for imports
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from lookup.app.api.router import api_router
from lookup.app.consumers.lookup_consumer import LookupConsumer
from lookup.app.services.embedding_service import get_lookup_embedding_service
from lookup.config.config import get_lookup_config


# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# Global consumer instance and task
_consumer: Optional[LookupConsumer] = None
_consumer_task: Optional[asyncio.Task] = None


@asynccontextmanager
async def lifespan(app: FastAPI):
    """
    Application lifespan manager.

    Handles startup and shutdown events.
    Starts SQS consumer as background task if queue is configured.
    """
    global _consumer, _consumer_task

    # Startup
    logger.info("Starting Lookup Service")

    # Eagerly initialize OpenAI embedding client
    get_lookup_embedding_service()

    # Start SQS consumer if enabled
    config = get_lookup_config()
    if config.sqs_enabled:
        if config.sqs_queue_name:
            logger.info(f"Starting SQS consumer for queue: {config.sqs_queue_name}")
            _consumer = LookupConsumer(queue_name=config.sqs_queue_name)
            _consumer_task = asyncio.create_task(_run_consumer_with_restart())
        else:
            logger.warning("SQS enabled but queue name not configured")
    else:
        logger.info("SQS consumer disabled")

    yield  # Application runs here

    # Shutdown
    logger.info("Shutting down Lookup Service")

    # Stop SQS consumer
    if _consumer:
        logger.info("Stopping SQS consumer...")
        await _consumer.stop()

    if _consumer_task and not _consumer_task.done():
        _consumer_task.cancel()
        try:
            await _consumer_task
        except asyncio.CancelledError:
            pass

    logger.info("Lookup Service shutdown complete")


async def _run_consumer_with_restart():
    """
    Run the SQS consumer with automatic restart on failure.
    """
    global _consumer
    max_retries = 5
    retry_count = 0
    base_delay = 5  # seconds

    while True:
        try:
            if not _consumer or not _consumer.queue_url:
                logger.error("SQS consumer has no queue URL; exiting restart loop")
                break
            await _consumer.start()
        except asyncio.CancelledError:
            logger.info("SQS consumer task cancelled")
            break
        except Exception as e:
            retry_count += 1
            if retry_count >= max_retries:
                logger.error(f"SQS consumer failed after {max_retries} retries: {e}")
                break

            delay = base_delay * (2 ** (retry_count - 1))  # Exponential backoff
            logger.warning(f"SQS consumer error (retry {retry_count}/{max_retries}): {e}. Restarting in {delay}s...")
            await asyncio.sleep(delay)
        else:
            # Reset retry count on successful run
            retry_count = 0
            # Check if consumer stopped intentionally
            if not _consumer._running:
                logger.info("SQS consumer stopped; exiting restart loop")
                break


def create_app() -> FastAPI:
    """
    Create and configure the FastAPI application.

    Returns:
        Configured FastAPI application instance
    """
    app = FastAPI(
        title="Lookup Service API",
        description="Product lookup service for URL and name matching",
        version="1.0.0",
        lifespan=lifespan
    )

    # CORS middleware
    app.add_middleware(
        CORSMiddleware,
        allow_origins=["*"],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

    # Include API router
    app.include_router(api_router)

    # Root endpoint
    @app.get("/")
    def root():
        return {
            "service": "lookup",
            "status": "healthy",
            "version": "1.0.0"
        }

    return app


# Create application instance
app = create_app()


if __name__ == "__main__":
    import uvicorn
    port = int(os.getenv("SERVICE_PORT", "8002"))
    uvicorn.run(
        "main_lookup:app",
        host="0.0.0.0",
        port=port,
        reload=True
    )
