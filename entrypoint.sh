#!/usr/bin/env bash
set -e  # Exit immediately if a command exits with a non-zero status

SERVICE_TYPE=${SERVICE_TYPE:-agentic}  # agentic, discovery, discovery-consumer, lookup

if [ "$SERVICE_TYPE" = "discovery" ]; then
    echo "-------------------------------"
    echo "Starting Flash Discovery API Service"
    echo "-------------------------------"
    MAIN_MODULE="main_discovery:app"
    PORT=${SERVICE_PORT:-8001}
elif [ "$SERVICE_TYPE" = "discovery-consumer" ]; then
    echo "-------------------------------"
    echo "Starting Flash Discovery SQS Consumer Service"
    echo "-------------------------------"
    exec opentelemetry-instrument python -m discovery.app.consumers.consumer_runner
elif [ "$SERVICE_TYPE" = "lookup" ]; then
    echo "-------------------------------"
    echo "Starting Lookup Service"
    echo "-------------------------------"
    MAIN_MODULE="main_lookup:app"
    PORT=${SERVICE_PORT:-8002}
else
    echo "-------------------------------"
    echo "Starting Agentic AI Service"
    echo "-------------------------------"
    MAIN_MODULE="main:app"
    PORT=${SERVICE_PORT:-8000}
fi

WORKERS=${SERVICE_WORKERS:-2}

# Instrument Uvicorn with OpenTelemetry
exec opentelemetry-instrument gunicorn $MAIN_MODULE \
    --worker-class uvicorn.workers.UvicornWorker \
    --workers "$WORKERS" \
    --preload \
    --bind 0.0.0.0:$PORT