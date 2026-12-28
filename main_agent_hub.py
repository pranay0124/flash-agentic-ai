"""
Flash Agent Hub Service — Entry Point.

Powers the Ask Flash tab's Agent Hub: an internal ingest API (the hub forwards its sync-stage events here;
deep research writes in-process) and the consumer read APIs (chips / chart / run log / detail) under /v2.

Usage: set MAIN_MODULE=main_agent_hub:app (see entrypoint.sh). Tables live in cortex `agents` schema and
are assumed to already exist.
"""
import logging

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from agent_hub.app.api.router import api_router

logger = logging.getLogger(__name__)


def create_app() -> FastAPI:
    app = FastAPI(title="Flash Agent Hub API", version="1.0.0")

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

    uvicorn.run("main_agent_hub:app", host="0.0.0.0", port=8000, reload=False)
